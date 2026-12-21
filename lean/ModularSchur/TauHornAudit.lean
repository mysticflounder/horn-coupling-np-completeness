/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ModularSchur.TauHornReduction

/-!
# Axiom audit for the Horn saving reduction

The note `docs/proofs/horn-circuit-2026-12-14.md` cites two Lean files: `TauHornFormal`
(the matching-cost identity, bounded omission propagation and the two-way saving criterion for
abstract Horn rows) and `TauHornReduction` (the finite saving reduction from monotone circuits
with unrestricted fan-out). The project-internal import closure of `TauHornReduction` is
`TauProjectedHitting`, `TauHornFormal` and `TauHornReduction`. (In the source project the
closure also contains `Basic`, and `TauProjectedHitting` is a longer file; here `Basic` is
not published and `TauProjectedHitting` contains only the definition `Hits`.)

The `#eval` below reads the compiled modules from the environment, not the source text. It
checks that these three modules are the whole project-internal closure. It takes every constant
that they declare (definitions, theorems, auxiliary and private constants included), collects
the axioms of each, and fails the build unless the axioms of every constant are among
`propext`, `Classical.choice` and `Quot.sound`. It also fails if a constant has the `isUnsafe` or
`isPartial` flag, or a foreign-function or implementation-override attribute.
It then prints the axioms of every public theorem of the two cited namespaces in the format
of `#print axioms`. The `#print axioms` commands at the end repeat the output of Lean's own
command for the results that the note cites.
-/

namespace ModularSchur.TauHornAudit

open Lean Elab Command

/-- The axioms that a result may depend on. -/
def allowedAxioms : List Name := [`propext, `Classical.choice, `Quot.sound]

/-- The project-internal import closure of `ModularSchur.TauHornReduction`. -/
def auditedModules : List Name :=
  [`ModularSchur.TauProjectedHitting, `ModularSchur.TauHornFormal,
    `ModularSchur.TauHornReduction]

/-- The namespaces of the two files that the note cites. -/
def citedNamespaces : List Name := [`ModularSchur.TauHornFormal, `ModularSchur.TauHornReduction]

/-- Every constant that a module declares, auxiliary and private constants included. -/
def declaredIn (env : Environment) (m : Name) : Array ConstantInfo :=
  match env.header.moduleNames.idxOf? m with
  | some i => env.header.moduleData[i]!.constants
  | none => #[]

/-- A public theorem of a cited namespace: not private, not an auxiliary name, and written in
the source (it has a declaration range, which Lean does not record for generated lemmas such as
`injEq`, `sizeOf_spec`, `eq_def` or `congr_eq_1`). -/
def isPublicTheorem (ci : ConstantInfo) : CommandElabM Bool := do
  match ci with
  | .thmInfo _ =>
    if isPrivateName ci.name || ci.name.isInternalDetail ||
        !citedNamespaces.any (·.isPrefixOf ci.name) then
      return false
    return (← findDeclarationRanges? ci.name).isSome
  | _ => return false

/-- The function `T.ctorIdx` that Lean generates for an inductive type `T` is implemented by
the compiler-generated `T.ctorIdx._impl`; this is not a user declaration. -/
def isGeneratedCtorIdx (env : Environment) (n : Name) : Bool :=
  n.getString! == "ctorIdx" && (match env.find? n.getPrefix with
    | some (.inductInfo _) => true
    | _ => false) &&
    Compiler.getImplementedBy? env n == some (n ++ `_impl)

/-- The theorems that the note's Lean paragraph names, by content: the matching-cost identity,
bounded omission propagation, the two-way saving criterion, and the circuit reduction. -/
def citedTheorems : List Name :=
  [`ModularSchur.TauHornFormal.Matching.cost_identity,
    `ModularSchur.TauHornFormal.Matching.stable,
    `ModularSchur.TauHornFormal.Matching.closure_subset,
    `ModularSchur.TauHornFormal.Matching.accept_of_hits,
    `ModularSchur.TauHornFormal.Matching.hits_of_accept,
    `ModularSchur.TauHornFormal.Matching.saving_iff,
    `ModularSchur.TauHornReduction.Circuit.saving,
    `ModularSchur.TauHornReduction.Circuit.reduction]

#eval show CommandElabM Unit from do
  let env ← getEnv
  let internal := env.header.moduleNames.filter (·.getRoot == `ModularSchur)
  unless internal.all auditedModules.contains && auditedModules.all internal.contains do
    throwError "the audited modules {auditedModules} are not the project-internal import \
      closure {internal}"
  let mut constants := 0
  let mut union : Array Name := #[]
  let mut lines : Array String := #[]
  let mut publicTheorems : Array Name := #[]
  for m in auditedModules do
    let cs := declaredIn env m
    if cs.isEmpty then
      throwError "module {m} was not found or declares no constants"
    for ci in cs do
      constants := constants + 1
      let axs := (← collectAxioms ci.name).qsort Name.lt
      for a in axs do
        unless allowedAxioms.contains a do
          throwError "{ci.name} depends on {a}, which is not one of the allowed axioms"
        unless union.contains a do union := union.push a
      -- compiler-generated auxiliary constants are not user declarations
      unless ci.name.isInternalDetail do
        if ci.isUnsafe || ci.isPartial then
          throwError "{ci.name} has the isUnsafe or isPartial flag"
        if isExtern env ci.name ||
            ((Compiler.getImplementedBy? env ci.name).isSome &&
              !isGeneratedCtorIdx env ci.name) then
          throwError "{ci.name} carries a foreign-function or implementation-override attribute"
      if ← isPublicTheorem ci then
        publicTheorems := publicTheorems.push ci.name
        lines := lines.push <|
          if axs.isEmpty then s!"'{ci.name}' does not depend on any axioms"
          else s!"'{ci.name}' depends on axioms: {axs.toList}"
  for n in citedTheorems do
    unless publicTheorems.contains n do
      throwError "the cited theorem {n} is not among the public theorems"
  let header := s!"audited modules: {auditedModules}\n\
    constants checked: {constants}; public theorems of the cited namespaces: \
    {publicTheorems.size}\n\
    axioms used by the three modules: {union.qsort Name.lt |>.toList}"
  logInfo (header ++ "\n" ++ "\n".intercalate (lines.qsort (· < ·)).toList)

-- the results the note cites
#print axioms TauHornFormal.Matching.cost_identity
#print axioms TauHornFormal.Matching.stable
#print axioms TauHornFormal.Matching.closure_subset
#print axioms TauHornFormal.Matching.accept_of_hits
#print axioms TauHornFormal.Matching.hits_of_accept
#print axioms TauHornFormal.Matching.saving_iff
#print axioms TauHornReduction.Circuit.saving
#print axioms TauHornReduction.Circuit.reduction

end ModularSchur.TauHornAudit
