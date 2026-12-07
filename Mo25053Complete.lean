import Mathlib

/-!
# Complete mo-25053 classification: standalone proof

Lean 4.33.1 / Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
The theorem OMA.S_mo_25053.main retains the exact previously proposed statement.
This file imports only Mathlib. Additional proofs are inlined from modules/.
Earlier conditional assembly lemmas remain available, but the final theorem
supplies every required input. There is no remaining assumption in main.

ATLAS Birkhoff adaptation: original copyright headers are preserved below.
The full upstream license, including its prefatory usage notice, follows.
Source: https://github.com/Deicyde/atlas-lean/tree/035e1808ca0c8983682b74153a02628d616d77ce
User-supplied mathematical classification and proof:
https://github.com/lefttosolve2/open-math-agents/issues/199128#issuecomment-7485286533
-/

/- BEGIN UNMODIFIED ATLAS LICENSE
Codebase is not intended for use to train, fine-tune, distill, evaluate, or otherwise develop ML models


                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "[]"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright [yyyy] [name of copyright owner]

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.

END UNMODIFIED ATLAS LICENSE -/

/- BEGIN SOURCE: modules/MathlibExt/Dynamics/Ergodic/Birkhoff.lean -/
/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

/- Local compatibility adaptation for Lean/Mathlib 4.33.1; original source:
https://github.com/Deicyde/atlas-lean/tree/035e1808ca0c8983682b74153a02628d616d77ce
Changes: API names and exact invariance argument; see compatibility.patch. -/



section
namespace MathlibExt.Dynamics.Ergodic.BirkhoffWanted

open MeasureTheory

/-!
# Birkhoff pointwise ergodic theorem

Proves the ergodic-case Birkhoff pointwise ergodic theorem for real integrable functions.
-/

/-- Hopf maximal ergodic theorem: the integral of `f` over the maximal set is nonnegative. -/
theorem maximal_ergodic
    {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsFiniteMeasure μ]
    {T : α → α} (hT : MeasurePreserving T μ μ)
    {f : α → ℝ} (hf : Measurable f) (hfi : Integrable f μ) :
    0 ≤ ∫ x in {x | ∃ n, 0 < birkhoffSum T f n x}, f x ∂μ := by
  have hne : ∀ n : ℕ, (Finset.range (n + 1)).Nonempty :=
    fun n => ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ n)⟩
  set M : ℕ → α → ℝ := fun n => (Finset.range (n + 1)).sup' (hne n)
    (fun k : ℕ => fun x : α => birkhoffSum T f k x) with hMdef
  have hS_meas : ∀ k : ℕ, Measurable (fun x : α => birkhoffSum T f k x) := by
    intro k
    unfold birkhoffSum
    apply Finset.measurable_sum
    intro j _
    exact hf.comp ((hT.iterate j).measurable)
  have hM_meas : ∀ n : ℕ, Measurable (M n) := by
    intro n
    rw [hMdef]
    exact Finset.measurable_sup' _ (fun k _ => hS_meas k)
  have hS_int : ∀ k : ℕ, Integrable (fun x : α => birkhoffSum T f k x) μ := by
    intro k
    unfold birkhoffSum
    apply integrable_finsetSum
    intro j _
    exact (hT.iterate j).integrable_comp_of_integrable hfi
  have hM_pt : ∀ (n : ℕ) (x : α), M n x =
      (Finset.range (n + 1)).sup' (hne n) (fun k => birkhoffSum T f k x) := by
    intro n x
    have hmeq : M n x = ((Finset.range (n + 1)).sup' (hne n)
      (fun k : ℕ => fun x : α => birkhoffSum T f k x)) x := by rw [hMdef]
    rw [hmeq, Finset.sup'_apply]
  have hS0 : ∀ x : α, birkhoffSum T f 0 x = 0 := fun x => birkhoffSum_zero T f x
  have hM_nonneg : ∀ (n : ℕ) (x : α), 0 ≤ M n x := by
    intro n x
    rw [hM_pt n x, ← hS0 x]
    exact Finset.le_sup' (fun k => birkhoffSum T f k x)
      (Finset.mem_range.mpr (Nat.zero_lt_succ n))
  have hM_int : ∀ n : ℕ, Integrable (M n) μ := by
    intro n
    apply Integrable.mono' (g := fun x => ∑ k ∈ Finset.range (n + 1), ‖birkhoffSum T f k x‖)
    · apply integrable_finsetSum
      intro k _
      exact (hS_int k).norm
    · exact (hM_meas n).aestronglyMeasurable
    · filter_upwards with x
      rw [Real.norm_eq_abs, abs_of_nonneg (hM_nonneg n x), hM_pt n x]
      obtain ⟨k, hk, hkeq⟩ := Finset.exists_mem_eq_sup' (hne n)
        (fun k => birkhoffSum T f k x)
      rw [hkeq]
      calc birkhoffSum T f k x ≤ ‖birkhoffSum T f k x‖ := le_abs_self _
        _ ≤ ∑ k ∈ Finset.range (n + 1), ‖birkhoffSum T f k x‖ :=
          Finset.single_le_sum (f := fun j => ‖birkhoffSum T f j x‖)
            (fun j _ => norm_nonneg _) hk
  have hkey : ∀ (n : ℕ) (x : α), 0 < M n x → M n x ≤ f x + M n (T x) := by
    intro n x hx
    obtain ⟨k, hk, hkeq⟩ := Finset.exists_mem_eq_sup' (hne n)
      (fun k => birkhoffSum T f k x)
    have hk0 : k ≠ 0 := by
      intro hkk
      subst hkk
      rw [hM_pt n x, hkeq, hS0 x] at hx
      exact lt_irrefl 0 hx
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hk0
    subst hj
    have hkmem : j + 1 ∈ Finset.range (n + 1) := hk
    have hjmem : j ∈ Finset.range (n + 1) := by
      rw [Finset.mem_range] at hkmem ⊢
      omega
    have hS : birkhoffSum T f (j + 1) x = f x + birkhoffSum T f j (T x) :=
      birkhoffSum_succ' T f j x
    have hle : birkhoffSum T f j (T x) ≤ M n (T x) := by
      rw [hM_pt n (T x)]
      exact Finset.le_sup' (fun k => birkhoffSum T f k (T x)) hjmem
    rw [hM_pt n x, hkeq, hS]
    gcongr
  have hper : ∀ n : ℕ, 0 ≤ ∫ x in {x | 0 < M n x}, f x ∂μ := by
    intro n
    have hA_meas : MeasurableSet {x : α | 0 < M n x} :=
      measurableSet_lt measurable_const (hM_meas n)
    have hMT_int : Integrable (fun x => M n (T x)) μ :=
      hT.integrable_comp_of_integrable (hM_int n)
    have hM_on : IntegrableOn (M n) {x : α | 0 < M n x} μ := (hM_int n).integrableOn
    have hMT_on : IntegrableOn (fun x => M n (T x)) {x : α | 0 < M n x} μ :=
      hMT_int.integrableOn
    have hf_on : IntegrableOn f {x : α | 0 < M n x} μ := hfi.integrableOn
    have hsub_on : IntegrableOn (fun x => M n x - M n (T x)) {x : α | 0 < M n x} μ :=
      hM_on.sub hMT_on
    have hmono : ∫ x in {x : α | 0 < M n x}, (M n x - M n (T x)) ∂μ
        ≤ ∫ x in {x : α | 0 < M n x}, f x ∂μ := by
      apply setIntegral_mono_on hsub_on hf_on hA_meas
      intro x hx
      have h := hkey n x hx
      linarith
    have hsplit : (∫ x in {x : α | 0 < M n x}, (M n x - M n (T x)) ∂μ)
        = (∫ x in {x : α | 0 < M n x}, M n x ∂μ)
          - (∫ x in {x : α | 0 < M n x}, M n (T x) ∂μ) := by
      have h := integral_sub (μ := μ.restrict {x : α | 0 < M n x}) hM_on hMT_on
      simpa using h
    have hMeq : (∫ x in {x : α | 0 < M n x}, M n x ∂μ) = (∫ x, M n x ∂μ) := by
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro x hx
      have hxle : M n x ≤ 0 := le_of_not_gt hx
      have hnn := hM_nonneg n x
      have hzero : M n x = 0 := le_antisymm hxle hnn
      exact hzero
    have hMTle : (∫ x in {x : α | 0 < M n x}, M n (T x) ∂μ)
        ≤ (∫ x, M n (T x) ∂μ) := by
      apply setIntegral_le_integral hMT_int
      filter_upwards with x
      exact hM_nonneg n (T x)
    have hTMeq : (∫ x, M n (T x) ∂μ) = (∫ x, M n x ∂μ) := by
      have hmap : Measure.map T μ = μ := hT.map_eq
      have hint : ∫ y, M n y ∂(Measure.map T μ) = ∫ x, M n (T x) ∂μ :=
        integral_map (μ := μ) (φ := T) (f := M n) hT.measurable.aemeasurable
          ((hM_meas n).aestronglyMeasurable (μ := Measure.map T μ))
      rw [hmap] at hint
      exact hint.symm
    linarith
  have hmono : Monotone (fun n => {x : α | 0 < M n x}) := by
    intro n m hnm x hx
    change 0 < M m x
    have hsub : Finset.range (n + 1) ⊆ Finset.range (m + 1) := by
      intro y hy
      rw [Finset.mem_range] at hy ⊢
      omega
    have hle : M n x ≤ M m x := by
      rw [hM_pt n x]
      obtain ⟨k, hk, hkeq⟩ := Finset.exists_mem_eq_sup' (hne n)
        (fun k => birkhoffSum T f k x)
      rw [hkeq, hM_pt m x]
      exact Finset.le_sup' (fun k => birkhoffSum T f k x) (hsub hk)
    exact lt_of_lt_of_le hx hle
  have hmeas : ∀ n : ℕ, MeasurableSet ((fun n => {x : α | 0 < M n x}) n) :=
    fun n => measurableSet_lt measurable_const (hM_meas n)
  have hunion : (⋃ n, {x : α | 0 < M n x}) = {x | ∃ n, 0 < birkhoffSum T f n x} := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
    constructor
    · intro ⟨n, hn⟩
      obtain ⟨k, hk, hkeq⟩ := Finset.exists_mem_eq_sup' (hne n)
        (fun k => birkhoffSum T f k x)
      rw [hM_pt n x] at hn
      rw [hkeq] at hn
      exact ⟨k, hn⟩
    · intro ⟨n, hn⟩
      refine ⟨n, ?_⟩
      rw [hM_pt n x]
      exact lt_of_lt_of_le hn (Finset.le_sup' (fun k => birkhoffSum T f k x)
        (Finset.mem_range.mpr (Nat.lt_succ_self n)))
  have hlim := tendsto_setIntegral_of_monotone (E := ℝ) (f := f)
    (fun n => hmeas n) hmono hfi.integrableOn
  rw [hunion] at hlim
  exact ge_of_tendsto hlim (Filter.Eventually.of_forall hper)

/-- Maximal divergence set where some Birkhoff sum exceeds `n * q` for a rational `q > c`. -/
noncomputable def DickSet {α : Type*} [MeasurableSpace α]
    (T : α → α) (g : α → ℝ) (c : ℝ) : Set α :=
  ⋃ (q : ℚ) (_ : c < (q : ℝ)), ⋂ (N : ℕ), ⋃ (n : ℕ) (_ : N ≤ n),
    {x | (n : ℝ) * (q : ℝ) < birkhoffSum T g n x}

/-- The maximal divergence set is measurable. -/
theorem dick_measurable
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {T : α → α} (hT : MeasurePreserving T μ μ)
    {g : α → ℝ} (hg : Measurable g) (c : ℝ) :
    MeasurableSet (DickSet T g c) := by
  unfold DickSet
  apply MeasurableSet.iUnion; intro q
  apply MeasurableSet.iUnion; intro _
  apply MeasurableSet.iInter; intro N
  apply MeasurableSet.iUnion; intro n
  apply MeasurableSet.iUnion; intro _
  apply measurableSet_lt measurable_const
  unfold birkhoffSum
  apply Finset.measurable_sum
  intro j _
  exact hg.comp ((hT.iterate j).measurable)

/-- Membership in the maximal divergence set, unfolded. -/
theorem dick_mem {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ} {x : α} :
    x ∈ DickSet T g c ↔ ∃ q : ℚ, c < (q : ℝ) ∧
      ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ (n : ℝ) * (q : ℝ) < birkhoffSum T g n x := by
  unfold DickSet
  simp only [Set.mem_iUnion, Set.mem_iInter, Set.mem_ofPred_eq, exists_prop]

private theorem large_n_pos (d B : ℝ) (hd : 0 < d) :
    ∃ K : ℕ, ∀ n : ℕ, K ≤ n → 0 < (n : ℝ) * d + B := by
  obtain ⟨K, hK⟩ := exists_nat_gt ((-B + 1) / d)
  refine ⟨K, fun n hn => ?_⟩
  have hnR : (K : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hn
  have hKd : -B + 1 < (K : ℝ) * d := by
    have := (div_lt_iff₀ hd).mp hK
    linarith
  have hnd : (K : ℝ) * d ≤ (n : ℝ) * d :=
    mul_le_mul_of_nonneg_right hnR hd.le
  linarith

private theorem dick_fwd {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ}
    {x : α} (hx : x ∈ DickSet T g c) : T x ∈ DickSet T g c := by
  rw [dick_mem] at hx ⊢
  obtain ⟨q, hcq, hfreq⟩ := hx
  obtain ⟨q', hcq', hqq'⟩ := exists_rat_btwn hcq
  refine ⟨q', hcq', fun N => ?_⟩
  have hd : (0 : ℝ) < (q : ℝ) - (q' : ℝ) := sub_pos.mpr hqq'
  obtain ⟨K, hK⟩ := large_n_pos ((q : ℝ) - (q' : ℝ)) ((q : ℝ) - g x) hd
  obtain ⟨m, hmN, hm⟩ := hfreq (N + K + 1)
  have hm0 : m ≠ 0 := by
    intro hmm
    subst hmm
    simp [birkhoffSum_zero] at hm
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hm0
  subst hj
  have hjN : N ≤ j := by omega
  have hjK : K ≤ j := by omega
  refine ⟨j, hjN, ?_⟩
  have hS : birkhoffSum T g (j + 1) x = g x + birkhoffSum T g j (T x) :=
    birkhoffSum_succ' T g j x
  have hpos := hK j hjK
  have hm' : ((j + 1 : ℕ) : ℝ) * (q : ℝ) < birkhoffSum T g (j + 1) x := hm
  push_cast at hm'
  have hST : birkhoffSum T g j (T x) = birkhoffSum T g (j + 1) x - g x := by
    rw [hS]; ring
  rw [hST]
  nlinarith [hm', hpos, hS]

private theorem dick_bwd {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ}
    {x : α} (hx : T x ∈ DickSet T g c) : x ∈ DickSet T g c := by
  rw [dick_mem] at hx ⊢
  obtain ⟨q, hcq, hfreq⟩ := hx
  obtain ⟨q', hcq', hqq'⟩ := exists_rat_btwn hcq
  refine ⟨q', hcq', fun N => ?_⟩
  have hd : (0 : ℝ) < (q : ℝ) - (q' : ℝ) := sub_pos.mpr hqq'
  obtain ⟨K, hK⟩ := large_n_pos ((q : ℝ) - (q' : ℝ)) (g x - (q' : ℝ)) hd
  obtain ⟨n, hnNK, hn⟩ := hfreq (N + K)
  have hnK : K ≤ n := by omega
  have hnN : N ≤ n + 1 := by omega
  refine ⟨n + 1, hnN, ?_⟩
  have hS : birkhoffSum T g (n + 1) x = g x + birkhoffSum T g n (T x) :=
    birkhoffSum_succ' T g n x
  have hpos := hK n hnK
  rw [hS]
  push_cast
  nlinarith [hn, hpos, hS]

/-- The maximal divergence set is invariant under `T`. -/
theorem dick_inv {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ} :
    T ⁻¹' DickSet T g c = DickSet T g c := by
  ext y
  rw [Set.mem_preimage]
  exact ⟨fun h => dick_bwd h, fun h => dick_fwd h⟩

private theorem dick_step_iff {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ} {x : α} :
    (T x ∈ DickSet T g c) ↔ (x ∈ DickSet T g c) := ⟨dick_bwd, dick_fwd⟩

/-- The maximal divergence set is invariant under iterates of `T`. -/
theorem dick_iter {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ} (k : ℕ) (x : α) :
    (T^[k] x ∈ DickSet T g c) ↔ (x ∈ DickSet T g c) := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    exact Iff.trans (ih (T x)) dick_step_iff

/-- Birkhoff sums of the truncated function agree with shifted sums inside an invariant set. -/
theorem dick_sum_in {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ}
    (D : Set α)
    (hiter : ∀ (k : ℕ) (x : α), (T^[k] x ∈ D) ↔ (x ∈ D))
    (hfun : α → ℝ) (hfundef : ∀ y : α, hfun y = D.indicator (fun y => g y - c) y)
    (x : α) (hx : x ∈ D) (n : ℕ) :
    birkhoffSum T hfun n x = birkhoffSum T g n x - n * c := by
  unfold birkhoffSum
  have hterm : ∀ k ∈ Finset.range n, hfun (T^[k] x) = g (T^[k] x) - c := by
    intro k _
    rw [hfundef]
    exact Set.indicator_of_mem ((hiter k x).mpr hx) _
  rw [Finset.sum_congr rfl hterm, Finset.sum_sub_distrib, Finset.sum_const,
    Finset.card_range, nsmul_eq_mul]

/-- Birkhoff sums of the truncated function vanish outside an invariant set. -/
theorem dick_sum_out {α : Type*} [MeasurableSpace α]
    {T : α → α} {g : α → ℝ} {c : ℝ}
    (D : Set α)
    (hiter : ∀ (k : ℕ) (x : α), (T^[k] x ∈ D) ↔ (x ∈ D))
    (hfun : α → ℝ) (hfundef : ∀ y : α, hfun y = D.indicator (fun y => g y - c) y)
    (x : α) (hx : x ∉ D) (n : ℕ) :
    birkhoffSum T hfun n x = 0 := by
  unfold birkhoffSum
  apply Finset.sum_eq_zero
  intro k _
  rw [hfundef]
  apply Set.indicator_of_notMem
  exact fun hmem => hx ((hiter k x).mp hmem)

private theorem dick_null
    {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsFiniteMeasure μ]
    [IsProbabilityMeasure μ]
    {T : α → α} (hT : Ergodic T μ)
    {g : α → ℝ} (hg : Measurable g) (hgi : Integrable g μ)
    {c : ℝ} (hc : ∫ y, g y ∂μ < c) :
    μ (DickSet T g c) = 0 := by
  have hmp := hT.toMeasurePreserving
  have hDmeas : MeasurableSet (DickSet T g c) := dick_measurable hmp hg c
  have hinv : T ⁻¹' DickSet T g c = DickSet T g c := dick_inv
  have hiter : ∀ (k : ℕ) (x : α),
      (T^[k] x ∈ DickSet T g c) ↔ (x ∈ DickSet T g c) := fun k x => dick_iter k x
  set hfun : α → ℝ := (DickSet T g c).indicator (fun y => g y - c) with hfundef
  have hm_h : Measurable hfun := Measurable.indicator (hg.sub measurable_const) hDmeas
  have hi_h : Integrable hfun μ :=
    Integrable.indicator (hgi.sub (integrable_const c)) hDmeas
  have hfundef' : ∀ y : α,
      hfun y = (DickSet T g c).indicator (fun y => g y - c) y := fun y => rfl
  have hsum_in : ∀ x : α, x ∈ DickSet T g c → ∀ n : ℕ,
      birkhoffSum T hfun n x = birkhoffSum T g n x - n * c :=
    fun x hx n => dick_sum_in _ hiter hfun hfundef' x hx n
  have hsum_out : ∀ x : α, x ∉ DickSet T g c → ∀ n : ℕ,
      birkhoffSum T hfun n x = 0 :=
    fun x hx n => dick_sum_out _ hiter hfun hfundef' x hx n
  have hE : {x | ∃ n, 0 < birkhoffSum T hfun n x} = DickSet T g c := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := hx
      by_contra hxD
      rw [hsum_out x hxD n] at hn
      exact lt_irrefl 0 hn
    · intro hx
      have hxD : x ∈ DickSet T g c := hx
      rw [dick_mem] at hx
      obtain ⟨q, hcq, hfreq⟩ := hx
      obtain ⟨n, hn1, hnq⟩ := hfreq 1
      refine ⟨n, ?_⟩
      rw [hsum_in x hxD n]
      have hnpos : (0 : ℝ) < (n : ℝ) := by
        have h0n : 0 < n := Nat.lt_of_lt_of_le Nat.zero_lt_one hn1
        exact_mod_cast h0n
      have hqc : (0 : ℝ) < (q : ℝ) - c := sub_pos.mpr hcq
      have hmul : (0 : ℝ) < (n : ℝ) * ((q : ℝ) - c) := mul_pos hnpos hqc
      have heq : (n : ℝ) * (q : ℝ) - (n : ℝ) * c = (n : ℝ) * ((q : ℝ) - c) := by ring
      linarith
  have hmax := maximal_ergodic hmp hm_h hi_h
  rw [hE] at hmax
  have hcongr : ∫ x in DickSet T g c, hfun x ∂μ = ∫ x in DickSet T g c, (g x - c) ∂μ := by
    apply setIntegral_congr_ae hDmeas
    filter_upwards with x
    intro hx
    exact Set.indicator_of_mem hx _
  rw [hcongr] at hmax
  rcases hT.toPreErgodic.measure_self_or_compl_eq_zero hDmeas hinv with h0 | hc0
  · exact h0
  · exfalso
    have hgc : Integrable (fun y => g y - c) μ := hgi.sub (integrable_const c)
    have hadd := integral_add_compl hDmeas hgc
    have hcompl : ∫ x in (DickSet T g c)ᶜ, (g x - c) ∂μ = 0 :=
      setIntegral_measure_zero _ hc0
    have hint : ∫ x, (g x - c) ∂μ = (∫ y, g y ∂μ) - c := by
      rw [integral_sub hgi (integrable_const c)]
      congr 1
      rw [integral_const, probReal_univ, one_smul]
    have hDeq : ∫ x in DickSet T g c, (g x - c) ∂μ = (∫ y, g y ∂μ) - c := by
      linarith [hadd, hcompl, hint]
    linarith

private theorem upper_of_not_mem
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {T : α → α} {g : α → ℝ}
    {x : α} (hx : ∀ r : ℚ, (∫ y, g y ∂μ) < (r : ℝ) → x ∉ DickSet T g (r : ℝ))
    {b : ℝ} (hb : ∫ y, g y ∂μ < b) :
    ∀ᶠ n in Filter.atTop, birkhoffAverage ℝ T g n x < b := by
  obtain ⟨c, hc1, hc2⟩ := exists_rat_btwn hb
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hc2
  have hxD : x ∉ DickSet T g (c : ℝ) := hx c hc1
  rw [dick_mem, not_exists] at hxD
  have hxq : ¬ ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ (n : ℝ) * (q : ℝ) < birkhoffSum T g n x :=
    not_and.mp (hxD q) hq1
  rw [not_forall] at hxq
  obtain ⟨N, hN⟩ := hxq
  rw [not_exists] at hN
  have hball : ∀ n : ℕ, N ≤ n → birkhoffSum T g n x ≤ (n : ℝ) * (q : ℝ) := by
    intro n hn
    exact le_of_not_gt ((not_and.mp (hN n)) hn)
  rw [Filter.eventually_atTop]
  refine ⟨N ⊔ 1, fun n hn => ?_⟩
  have hnN : N ≤ n := le_trans le_sup_left hn
  have hn1 : 1 ≤ n := le_trans le_sup_right hn
  have hnR : (0 : ℝ) < (n : ℝ) := by
    have : (0 : ℝ) < ((1 : ℕ) : ℝ) := by norm_num
    have h1n : ((1 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn1
    linarith
  have hnpos : ((n : ℝ)) ≠ 0 := ne_of_gt hnR
  have hle := hball n hnN
  have havg : birkhoffAverage ℝ T g n x = (n : ℝ)⁻¹ * birkhoffSum T g n x := by
    unfold birkhoffAverage
    rw [smul_eq_mul]
  rw [havg]
  calc (n : ℝ)⁻¹ * birkhoffSum T g n x
      ≤ (n : ℝ)⁻¹ * ((n : ℝ) * (q : ℝ)) :=
        mul_le_mul_of_nonneg_left hle (inv_nonneg.mpr hnR.le)
    _ = (q : ℝ) := inv_mul_cancel_left₀ hnpos _
    _ < b := hq2

private theorem birkhoff_measurable
    {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {T : α → α} (hT : Ergodic T μ)
    {g : α → ℝ} (hg : Measurable g) (hgi : Integrable g μ) :
    ∀ᵐ x ∂μ, Filter.Tendsto (fun n => birkhoffAverage ℝ T g n x) Filter.atTop
      (nhds (∫ y, g y ∂μ)) := by
  have hnullU : ∀ q : ℚ, μ (if (∫ y, g y ∂μ) < (q : ℝ) then DickSet T g (q : ℝ) else ∅) = 0 := by
    intro q
    by_cases h : (∫ y, g y ∂μ) < (q : ℝ)
    · rw [if_pos h]
      exact dick_null hT hg hgi h
    · rw [if_neg h]
      exact measure_empty
  have hnullL : ∀ q : ℚ, μ (if (∫ y, -g y ∂μ) < (q : ℝ) then DickSet T (-g) (q : ℝ) else ∅) =
      0 := by
    intro q
    by_cases h : (∫ y, -g y ∂μ) < (q : ℝ)
    · rw [if_pos h]
      exact dick_null hT hg.neg hgi.neg h
    · rw [if_neg h]
      exact measure_empty
  have hU : ∀ᵐ x ∂μ, ∀ q : ℚ, x ∉ (if (∫ y, g y ∂μ) < (q : ℝ) then DickSet T g (q : ℝ) else ∅) := by
    rw [ae_all_iff]
    intro q
    exact measure_eq_zero_iff_ae_notMem.mp (hnullU q)
  have hL : ∀ᵐ x ∂μ, ∀ q : ℚ, x ∉
      (if (∫ y, -g y ∂μ) < (q : ℝ) then DickSet T (-g) (q : ℝ) else ∅) := by
    rw [ae_all_iff]
    intro q
    exact measure_eq_zero_iff_ae_notMem.mp (hnullL q)
  filter_upwards [hU.and hL] with x hx
  obtain ⟨hxU, hxL⟩ := hx
  have hxU' : ∀ r : ℚ, (∫ y, g y ∂μ) < (r : ℝ) → x ∉ DickSet T g (r : ℝ) := by
    intro r hr
    have h := hxU r
    rwa [if_pos hr] at h
  have hxL' : ∀ r : ℚ, (∫ y, -g y ∂μ) < (r : ℝ) → x ∉ DickSet T (-g) (r : ℝ) := by
    intro r hr
    have h := hxL r
    rwa [if_pos hr] at h
  rw [tendsto_order]
  constructor
  · intro a ha
    have hineg : ∫ y, -g y ∂μ = -∫ y, g y ∂μ := integral_neg g
    have hb : ∫ y, -g y ∂μ < -a := by
      rw [hineg]
      exact neg_lt_neg ha
    have hev := upper_of_not_mem (g := -g) hxL' hb
    filter_upwards [hev] with n hn
    rw [birkhoffAverage_neg] at hn
    exact neg_lt_neg_iff.mp hn
  · intro b hb
    exact upper_of_not_mem hxU' hb

/--
If `μ` is a probability measure, `T` is ergodic measure-preserving, and `g : α → ℝ` is integrable,
then `birkhoffAverage ℝ T g n x` converges for `μ`-a.e. `x` to `∫ y, g y ∂μ`. Source: G. D.
Birkhoff, Proc. Natl. Acad. Sci. USA 17 (1931); Walters, Intro to Ergodic Theory; Lean states
ergodic case for ℝ-valued integrable functions while general theorem gives conditional expectation
onto invariant σ-algebra.

Proves `Wanted` entry `birkhoff_pointwise_ergodic`.
-/
theorem birkhoff_pointwise_ergodic
    {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {T : α → α} (hT : Ergodic T μ)
    {g : α → ℝ} (hg : Integrable g μ) :
    ∀ᵐ x ∂μ, Filter.Tendsto (fun n => birkhoffAverage ℝ T g n x) Filter.atTop
      (nhds (∫ y, g y ∂μ)) := by
  set g' : α → ℝ := AEStronglyMeasurable.mk g hg.aestronglyMeasurable with hg'def
  have hm_g' : Measurable g' := hg.aestronglyMeasurable.stronglyMeasurable_mk.measurable
  have hae : g =ᵐ[μ] g' := hg.aestronglyMeasurable.ae_eq_mk
  have hi_g' : Integrable g' μ := hg.congr hae
  have hint_eq : ∫ y, g' y ∂μ = ∫ y, g y ∂μ := integral_congr_ae hae.symm
  have hqmp := hT.toMeasurePreserving.quasiMeasurePreserving
  have havg : ∀ n : ℕ, birkhoffAverage ℝ T g n =ᵐ[μ] birkhoffAverage ℝ T g' n :=
    fun n => Measure.QuasiMeasurePreserving.birkhoffAverage_ae_eq_of_ae_eq ℝ hqmp hae n
  have hmain := birkhoff_measurable hT hm_g' hi_g'
  have hall : ∀ᵐ x ∂μ, ∀ n : ℕ, birkhoffAverage ℝ T g n x = birkhoffAverage ℝ T g' n x := by
    rw [ae_all_iff]
    intro n
    exact havg n
  filter_upwards [hmain, hall] with x hx hallx
  rw [← hint_eq]
  exact hx.congr (fun n => (hallx n).symm)

end MathlibExt.Dynamics.Ergodic.BirkhoffWanted
end
/- END SOURCE: modules/MathlibExt/Dynamics/Ergodic/Birkhoff.lean -/

/- BEGIN SOURCE: modules/Mo25053Progress.lean -/

/-! Partial formalization of mo-25053. No axiom or proof placeholder.
The published classification is retained as a proposition, not asserted as proved.
Lean 4.33.1 / Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. -/

open MeasureTheory Filter Topology

namespace OMA.S_mo_25053

/-- The operator `T f (x) = (f (x + a) + f (x + b)) / 2`. -/
noncomputable def T (a b : AddCircle (1 : ℝ)) (f : AddCircle (1 : ℝ) → ℝ) : AddCircle (1 : ℝ) → ℝ :=
  fun x => (f (x + a) + f (x + b)) / 2

/-- Positive-multiple definition: the zero multiplier is excluded. -/
def FiniteAddOrder (x : AddCircle (1 : ℝ)) : Prop :=
  ∃ n : ℕ, 0 < n ∧ n • x = 0

/-- The two disjoint algebraic branches of the requested classification. -/
def RotationCondition (a b : AddCircle (1 : ℝ)) : Prop :=
  (0 < addOrderOf (a - b) ∧ addOrderOf (a - b) • b = 0) ∨
  (addOrderOf (a - b) = 0 ∧ FiniteAddOrder (a + b))

/-- A proposition VALUE: elaborating this definition does not prove the proposition. -/
def CorrectedStatement : Prop :=
    ∀ p : ℕ, 1 ≤ p → ∀ a b : AddCircle (1 : ℝ),
      ((∀ f : AddCircle (1 : ℝ) → ℝ, MemLp f p volume →
          (∀ᵐ x ∂volume, ∃ L : ℝ,
            Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L))) ↔
        ((0 < addOrderOf (a - b) ∧ addOrderOf (a - b) • b = 0) ∨
          (addOrderOf (a - b) = 0 ∧
            ∃ n : ℕ, 0 < n ∧ n • (a + b) = 0)))

/-- Exactly the convergence side of the published classification. -/
def AllConverge (p : ℕ) (a b : AddCircle (1 : ℝ)) : Prop :=
  ∀ f : AddCircle (1 : ℝ) → ℝ, MemLp f p volume →
    ∀ᵐ x ∂volume, ∃ L : ℝ,
      Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L)

namespace Formalization

abbrev X := AddCircle (1 : ℝ)

noncomputable def TC (a b : X) (f : X → ℂ) : X → ℂ :=
  fun x => (f (x + a) + f (x + b)) / 2

noncomputable def chi (q : ℕ) (x : X) : ℂ := AddCircle.toCircle (q • x)

theorem chi_norm (q : ℕ) (x : X) : ‖chi q x‖ = 1 := Circle.norm_coe _

theorem chi_ne_zero (q : ℕ) (x : X) : chi q x ≠ 0 := by
  intro h
  have := chi_norm q x
  simp [h] at this

theorem chi_add (q : ℕ) (x y : X) : chi q (x + y) = chi q x * chi q y := by
  simp only [chi, nsmul_add, AddCircle.toCircle_add, Circle.coe_mul]

theorem chi_eq_one_iff (q : ℕ) (x : X) : chi q x = 1 ↔ q • x = 0 := by
  constructor
  · intro h
    apply AddCircle.injective_toCircle (by norm_num : (1 : ℝ) ≠ 0)
    apply Subtype.coe_injective
    simpa only [chi, AddCircle.toCircle_zero, Circle.coe_one] using h
  · intro h
    simp [chi, h]

theorem chi_continuous (q : ℕ) : Continuous (chi q) := by
  exact continuous_subtype_val.comp
    (AddCircle.continuous_toCircle.comp (continuous_nsmul q))

theorem chi_re_memLp (q p : ℕ) : MemLp (fun x : X => (chi q x).re) p volume :=
  (Complex.continuous_re.comp (chi_continuous q)).memLp_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

theorem chi_im_memLp (q p : ℕ) : MemLp (fun x : X => (chi q x).im) p volume :=
  (Complex.continuous_im.comp (chi_continuous q)).memLp_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

theorem iterate_re (a b : X) (f : X → ℂ) (n : ℕ) (x : X) :
    ((TC a b)^[n] f x).re = (T a b)^[n] (fun y => (f y).re) x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', TC, T, Complex.div_ofNat_re, Complex.add_re, ih]

theorem iterate_im (a b : X) (f : X → ℂ) (n : ℕ) (x : X) :
    ((TC a b)^[n] f x).im = (T a b)^[n] (fun y => (f y).im) x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', TC, T, Complex.div_ofNat_im, Complex.add_im, ih]

theorem chi_eq_of_annihilate_difference (q : ℕ) (a b : X) (hd : q • (a - b) = 0) :
    chi q a = chi q b := by
  have h : q • a = q • b := sub_eq_zero.mp (by simpa only [nsmul_sub] using hd)
  simp only [chi, h]

theorem iterate_chi (q : ℕ) (a b : X) (n : ℕ) (x : X) :
    (TC a b)^[n] (chi q) x = ((chi q a + chi q b) / 2) ^ n * chi q x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    simp only [Function.iterate_succ_apply', TC, ih, chi_add, pow_succ]
    ring

/-- A unit-modulus geometric sequence can converge only for multiplier 1. -/
theorem unit_pow_converges_only_at_one (z L : ℂ) (hz : ‖z‖ = 1)
    (h : Tendsto (fun n : ℕ => z ^ n) atTop (𝓝 L)) : z = 1 := by
  have hnorm : ‖L‖ = 1 := by
    have hn := h.norm
    simp only [norm_pow, hz, one_pow] at hn
    exact tendsto_nhds_unique hn tendsto_const_nhds
  have hL : L ≠ 0 := by
    intro h0
    simp [h0] at hnorm
  have hs : Tendsto (fun n : ℕ => z ^ (n + 1)) atTop (𝓝 L) :=
    h.comp (tendsto_add_atTop_nat 1)
  have hm : Tendsto (fun n : ℕ => z ^ (n + 1)) atTop (𝓝 (L * z)) := by
    simpa only [pow_succ] using h.mul_const z
  have he : L * z = L * 1 := by
    simpa using (tendsto_nhds_unique hm hs)
  exact mul_left_cancel₀ hL he

/-- Full finite-order necessity, with no p>1 restriction: every annihilator of a-b
must annihilate b if all real L^p observables converge almost everywhere. -/
theorem annihilator_necessary (p q : ℕ) (a b : X)
    (hc : AllConverge p a b) (hd : q • (a - b) = 0) : q • b = 0 := by
  have hr := hc (fun x => (chi q x).re) (chi_re_memLp q p)
  have hi := hc (fun x => (chi q x).im) (chi_im_memLp q p)
  obtain ⟨x, hx⟩ := (hr.and hi).exists
  obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := hx
  have hcplx : Tendsto (fun n : ℕ => (TC a b)^[n] (chi q) x)
      atTop (𝓝 ((u : ℂ) + (v : ℂ) * Complex.I)) := by
    have h := (Complex.continuous_ofReal.continuousAt.tendsto.comp hu).add
      ((Complex.continuous_ofReal.continuousAt.tendsto.comp hv).mul_const Complex.I)
    convert h using 1
    ext n
    simp only [Function.comp_apply]
    rw [← iterate_re, ← iterate_im]
    exact (Complex.re_add_im _).symm
  have heq := chi_eq_of_annihilate_difference q a b hd
  have hseq : Tendsto (fun n : ℕ => (chi q b) ^ n * chi q x)
      atTop (𝓝 ((u : ℂ) + (v : ℂ) * Complex.I)) := by
    simpa only [iterate_chi, heq, add_self_div_two] using hcplx
  have hp := hseq.div_const (chi q x)
  have hpow : Tendsto (fun n : ℕ => (chi q b) ^ n) atTop
      (𝓝 (((u : ℂ) + (v : ℂ) * Complex.I) / chi q x)) := by
    simpa only [mul_div_cancel_right₀ _ (chi_ne_zero q x)] using hp
  exact (chi_eq_one_iff q b).mp
    (unit_pow_converges_only_at_one _ _ (chi_norm q b) hpow)

theorem finite_order_necessary (p : ℕ) (a b : X) (hc : AllConverge p a b) :
    addOrderOf (a - b) • b = 0 :=
  annihilator_necessary p (addOrderOf (a - b)) a b hc (addOrderOf_nsmul_eq_zero _)

theorem finite_order_counterexample (p : ℕ) (a b : X)
    (hb : addOrderOf (a - b) • b ≠ 0) :
    ∃ f : X → ℝ, MemLp f p volume ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ,
        Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L)) := by
  classical
  by_contra hn
  apply hb (finite_order_necessary p a b ?_)
  intro f hf
  by_contra hbad
  exact hn ⟨f, hf, hbad⟩


theorem T_swap (a b : X) : T a b = T b a := by
  funext f x
  simp only [T, add_comm]

theorem T_zero_zero (f : X → ℝ) : T 0 0 f = f := by
  funext x
  simp [T]

theorem allConverge_zero_zero (p : ℕ) : AllConverge p 0 0 := by
  intro f _
  filter_upwards [] with x
  refine ⟨f x, ?_⟩
  have h (n : ℕ) : (T 0 0)^[n] f = f := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [Function.iterate_succ_apply', ih, T_zero_zero]
  simpa only [h] using (tendsto_const_nhds : Tendsto (fun _ : ℕ => f x) atTop (𝓝 (f x)))

theorem diagonal_iff (p : ℕ) (c : X) : AllConverge p c c ↔ c = 0 := by
  constructor
  · intro h
    simpa using annihilator_necessary p 1 c c h (by simp)
  · rintro rfl
    exact allConverge_zero_zero p

/-- If a is an involution and b=0, averaging is a projection. -/
theorem T_idempotent_of_two_nsmul (a : X) (ha : 2 • a = 0) (f : X → ℝ) :
    T a 0 (T a 0 f) = T a 0 f := by
  have haa : a + a = 0 := by simpa only [two_nsmul] using ha
  funext x
  simp only [T, add_zero, add_assoc, haa]
  ring

theorem involution_iterate (a : X) (ha : 2 • a = 0) (f : X → ℝ) (n : ℕ) :
    (T a 0)^[n + 1] f = T a 0 f := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, T_idempotent_of_two_nsmul a ha]

theorem involution_converges (p : ℕ) (a : X) (ha : 2 • a = 0) :
    AllConverge p a 0 := by
  intro f _
  filter_upwards [] with x
  refine ⟨T a 0 f x, ?_⟩
  apply (tendsto_add_atTop_iff_nat 1).mp
  simpa only [involution_iterate a ha] using
    (tendsto_const_nhds : Tendsto (fun _ : ℕ => T a 0 f x) atTop (𝓝 (T a 0 f x)))

theorem two_torsion_cases (x : X) (hx : 2 • x = 0) :
    x = 0 ∨ x = ((1 / 2 : ℝ) : X) := by
  obtain ⟨m, hm, he⟩ := (AddCircle.nsmul_eq_zero_iff (by decide : 0 < 2)).mp hx
  have hc : m = 0 ∨ m = 1 := by omega
  rcases hc with rfl | rfl
  · left
    simpa using he.symm
  · right
    simpa using he.symm

/-- The finite-order branch is completely proved for q=2. -/
theorem order_two_sufficient (p : ℕ) (a b : X)
    (hq : addOrderOf (a - b) = 2) (hb : 2 • b = 0) : AllConverge p a b := by
  have hd : 2 • (a - b) = 0 := by
    simpa only [hq] using addOrderOf_nsmul_eq_zero (a - b)
  have ha : 2 • a = 0 := by simpa [nsmul_sub, hb] using hd
  rcases two_torsion_cases a ha with rfl | ha'
  · simpa only [AllConverge, T_swap 0 b] using involution_converges p b hb
  · rcases two_torsion_cases b hb with rfl | hb'
    · exact involution_converges p a ha
    · have hab : a = b := ha'.trans hb'.symm
      simp [hab] at hq

theorem order_two_classification (p : ℕ) (a b : X)
    (hq : addOrderOf (a - b) = 2) : AllConverge p a b ↔ 2 • b = 0 := by
  constructor
  · intro h
    simpa only [hq] using finite_order_necessary p a b h
  · exact order_two_sufficient p a b hq

/-- Algebraic factorization for the general finite-order branch. -/
theorem iterate_shift_lazy (a b : X) (f : X → ℝ) (n : ℕ) (x : X) :
    (T a b)^[n] f x = (T (a - b) 0)^[n] f (x + n • b) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    simp only [Function.iterate_succ_apply', T, ih, succ_nsmul, add_zero]
    congr 2
    · abel_nf
    · abel_nf

/-- The same factorization centered at c, valid before any limiting argument. -/
theorem iterate_centered (c h : X) (f : X → ℝ) (n : ℕ) (x : X) :
    (T (c + h) (c - h))^[n] f x = (T h (-h))^[n] f (x + n • c) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    simp only [Function.iterate_succ_apply', T, ih, succ_nsmul]
    congr 2
    · abel_nf
    · abel_nf

end Formalization

end OMA.S_mo_25053


/- END SOURCE: modules/Mo25053Progress.lean -/

/- BEGIN SOURCE: modules/Mo25053Spectral.lean -/

open MeasureTheory Filter Topology Finset

namespace OMA.S_mo_25053.Formalization

/-- Strict triangle inequality for distinct points on the complex unit circle. -/
theorem norm_average_lt_one (z w : ℂ) (hz : ‖z‖ = 1) (hw : ‖w‖ = 1) (hne : z ≠ w) :
    ‖(z + w) / 2‖ < 1 := by
  have hle : ‖z + w‖ ≤ 2 := by
    have h := norm_add_le z w
    rw [hz, hw] at h
    norm_num at h
    exact h
  have hlt : ‖z + w‖ < 2 := by
    by_contra h
    have he : ‖z + w‖ = ‖z‖ + ‖w‖ := by
      calc
        ‖z + w‖ = 2 := le_antisymm hle (not_lt.mp h)
        _ = ‖z‖ + ‖w‖ := by rw [hz, hw]; norm_num
    have hzw := norm_add_eq_iff_real.mp he
    simp only [hz, hw, one_smul] at hzw
    exact hne hzw
  rw [norm_div, Complex.norm_two]
  linarith

/-- A genuinely proved spectral prerequisite for BOTH infinite-difference branches. -/
theorem multiplier_strict (a b : X) (hd : addOrderOf (a - b) = 0)
    (q : ℕ) (hq : q ≠ 0) : ‖(chi q a + chi q b) / 2‖ < 1 := by
  apply norm_average_lt_one _ _ (chi_norm q a) (chi_norm q b)
  intro he
  have hn : q • a = q • b := by
    apply AddCircle.injective_toCircle (by norm_num : (1 : ℝ) ≠ 0)
    exact Subtype.coe_injective he
  have hz : q • (a - b) = 0 := by simp only [nsmul_sub, hn, sub_self]
  exact (addOrderOf_eq_zero_iff'.mp hd q (Nat.pos_of_ne_zero hq)) hz

theorem nonconstant_character_decay (a b : X) (hd : addOrderOf (a - b) = 0)
    (q : ℕ) (hq : q ≠ 0) (x : X) :
    Tendsto (fun n : ℕ => (TC a b)^[n] (chi q) x) atTop (𝓝 0) := by
  simpa only [iterate_chi, zero_mul] using
    (tendsto_pow_atTop_nhds_zero_of_norm_lt_one (multiplier_strict a b hd q hq)).mul_const
      (chi q x)

end OMA.S_mo_25053.Formalization

namespace OMA.S_mo_25053.FiniteModel

open Formalization
variable {q : ℕ} [NeZero q]

noncomputable def step (r s : ZMod q) (f : ZMod q → ℂ) : ZMod q → ℂ :=
  fun j => (f (j + r) + f (j + s)) / 2

noncomputable def e (k j : ZMod q) : ℂ := ZMod.stdAddChar (k * j)

noncomputable def lam (r s k : ZMod q) : ℂ := (e k r + e k s) / 2

theorem e_add (k j r : ZMod q) : e k (j + r) = e k j * e k r := by
  simp only [e, mul_add, AddChar.map_add_eq_mul]

theorem e_norm (k j : ZMod q) : ‖e k j‖ = 1 := by
  simpa only [e] using (ZMod.stdAddChar (N := q)).norm_apply (k * j)

theorem iterate_e (r s k j : ZMod q) (n : ℕ) :
    (step r s)^[n] (e k) j = lam r s k ^ n * e k j := by
  induction n generalizing j with
  | zero => simp
  | succ n ih =>
    simp only [Function.iterate_succ_apply', step, ih, e_add, lam, pow_succ]
    ring

theorem iterate_sum_mul (r s : ZMod q) (c : ZMod q → ℂ)
    (f : ZMod q → ZMod q → ℂ) (n : ℕ) (j : ZMod q) :
    (step r s)^[n] (fun x => ∑ k, c k * f k x) j =
      ∑ k, c k * (step r s)^[n] (f k) j := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', step, ih, ← Finset.sum_add_distrib,
      Finset.sum_div]
    apply Finset.sum_congr rfl
    intro k _
    ring

/-- Finite Fourier expansion, with no regularity assumption on f. -/
theorem expansion (f : ZMod q → ℂ) (j : ZMod q) :
    f j = ∑ k : ZMod q, ((q : ℂ)⁻¹ * ZMod.dft f k) * e k j := by
  have h := congrFun (ZMod.dft.symm_apply_apply f) j
  rw [ZMod.invDFT_apply] at h
  simpa only [smul_eq_mul, Finset.mul_sum, e, mul_comm, mul_left_comm, mul_assoc] using h.symm

/-- Complete convergence theorem for the finite cyclic model under its exact
Fourier obstruction condition. This is not yet the circle finite-branch theorem. -/
theorem converges (r s : ZMod q)
    (hper : ∀ k : ZMod q, e k r = e k s → e k s = 1)
    (f : ZMod q → ℂ) (j : ZMod q) :
    ∃ L : ℂ, Tendsto (fun n : ℕ => (step r s)^[n] f j) atTop (𝓝 L) := by
  classical
  have hl (k : ZMod q) : ∃ L : ℂ,
      Tendsto (fun n : ℕ => ((q : ℂ)⁻¹ * ZMod.dft f k) *
        (lam r s k ^ n * e k j)) atTop (𝓝 L) := by
    by_cases he : e k r = e k s
    · have hv : lam r s k = 1 := by simp [lam, he, hper k he]
      refine ⟨((q : ℂ)⁻¹ * ZMod.dft f k) * e k j, ?_⟩
      simpa only [hv, one_pow, one_mul] using tendsto_const_nhds
    · have hn : ‖lam r s k‖ < 1 :=
        norm_average_lt_one _ _ (e_norm k r) (e_norm k s) he
      refine ⟨0, ?_⟩
      simpa only [mul_zero, zero_mul] using
        ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hn).mul_const (e k j)).const_mul
          ((q : ℂ)⁻¹ * ZMod.dft f k)
  choose L hL using hl
  refine ⟨∑ k, L k, ?_⟩
  have hsum := tendsto_finsetSum Finset.univ (fun k _ => hL k)
  have hf : f = fun x => ∑ k : ZMod q, ((q : ℂ)⁻¹ * ZMod.dft f k) * e k x :=
    funext (expansion f)
  have hformula (n : ℕ) : (step r s)^[n] f j =
      ∑ k : ZMod q, ((q : ℂ)⁻¹ * ZMod.dft f k) * (lam r s k ^ n * e k j) := by
    conv_lhs => rw [hf]
    rw [iterate_sum_mul]
    simp only [iterate_e]
  simpa only [hformula] using hsum

theorem converges_of_unit_difference (r s : ZMod q) (hd : IsUnit (r - s))
    (f : ZMod q → ℂ) (j : ZMod q) :
    ∃ L : ℂ, Tendsto (fun n : ℕ => (step r s)^[n] f j) atTop (𝓝 L) := by
  apply converges r s _ f j
  intro k he
  have heq : k * r = k * s := ZMod.injective_stdAddChar he
  have hk : k = 0 := hd.mul_left_eq_zero.mp (by rw [mul_sub, heq, sub_self])
  simp [hk, e]

end OMA.S_mo_25053.FiniteModel

/- END SOURCE: modules/Mo25053Spectral.lean -/

/- BEGIN SOURCE: modules/Mo25053Finite.lean -/

open MeasureTheory Filter Topology

namespace OMA.S_mo_25053.Formalization

variable {q : ℕ} [NeZero q]

theorem chi_toAddCircle (k r : ZMod q) :
    chi k.val (ZMod.toAddCircle r) = FiniteModel.e k r := by
  change (AddCircle.toCircle (k.val • ZMod.toAddCircle r) : ℂ) =
    (AddCircle.toCircle (ZMod.toAddCircle (k * r)) : ℂ)
  rw [← map_nsmul, nsmul_eq_mul, ZMod.natCast_zmod_val]

theorem torsion_preimage (hq : 0 < q) (x : X) (hx : q • x = 0) :
    ∃ r : ZMod q, ZMod.toAddCircle r = x := by
  obtain ⟨m, _, hm⟩ := (AddCircle.nsmul_eq_zero_iff hq).mp hx
  refine ⟨(m : ZMod q), ?_⟩
  simpa only [ZMod.toAddCircle_natCast, mul_one] using hm

theorem finite_model_iterate (a b : X) (r s : ZMod q)
    (hr : ZMod.toAddCircle r = a) (hs : ZMod.toAddCircle s = b)
    (f : X → ℝ) (x : X) (n : ℕ) (j : ZMod q) :
    (FiniteModel.step r s)^[n] (fun k => (f (x + ZMod.toAddCircle k) : ℂ)) j =
      ((T a b)^[n] f (x + ZMod.toAddCircle j) : ℂ) := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', FiniteModel.step, T, ih, map_add,
      hr, hs, add_assoc, Complex.ofReal_div, Complex.ofReal_add, Complex.ofReal_ofNat]

/-- General finite-order sufficiency. Stronger than a.e.: for every real function,
the iterates converge at every point; no measurability or integrability is needed. -/
theorem finite_order_pointwise (a b : X) (hq : 0 < addOrderOf (a - b))
    (hb : addOrderOf (a - b) • b = 0) (f : X → ℝ) (x : X) :
    ∃ L : ℝ, Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L) := by
  let q := addOrderOf (a - b)
  let : NeZero q := ⟨Nat.ne_of_gt hq⟩
  have hd : q • (a - b) = 0 := addOrderOf_nsmul_eq_zero _
  have hbq : q • b = 0 := hb
  have ha : q • a = 0 := by simpa only [nsmul_sub, hbq, sub_zero] using hd
  obtain ⟨r, hr⟩ := torsion_preimage hq a ha
  obtain ⟨s, hs⟩ := torsion_preimage hq b hb
  have hper : ∀ k : ZMod q, FiniteModel.e k r = FiniteModel.e k s →
      FiniteModel.e k s = 1 := by
    intro k he
    have hc : chi k.val a = chi k.val b := by
      exact (congrArg (chi k.val) hr.symm).trans ((chi_toAddCircle k r).trans
        (he.trans ((chi_toAddCircle k s).symm.trans (congrArg (chi k.val) hs))))
    have hmul : k.val • a = k.val • b := by
      apply AddCircle.injective_toCircle (by norm_num : (1 : ℝ) ≠ 0)
      exact Subtype.coe_injective hc
    have hkd : k.val • (a - b) = 0 := by simp only [nsmul_sub, hmul, sub_self]
    have hdiv : q ∣ k.val := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hkd
    have hk0 : k.val = 0 := Nat.eq_zero_of_dvd_of_lt hdiv k.val_lt
    have hk : k = 0 := (ZMod.val_injective q) (by simpa using hk0)
    simp [hk, FiniteModel.e]
  obtain ⟨L, hL⟩ := FiniteModel.converges r s hper
    (fun k => (f (x + ZMod.toAddCircle k) : ℂ)) 0
  refine ⟨L.re, ?_⟩
  have h := Complex.continuous_re.continuousAt.tendsto.comp hL
  simpa only [Function.comp_def, finite_model_iterate a b r s hr hs,
    map_zero, add_zero, Complex.ofReal_re] using h

theorem finite_order_sufficient (p : ℕ) (a b : X) (hq : 0 < addOrderOf (a - b))
    (hb : addOrderOf (a - b) • b = 0) : AllConverge p a b := by
  intro f _
  exact Filter.Eventually.of_forall (finite_order_pointwise a b hq hb f)

/-- COMPLETE first branch of the published classification, including p=1. -/
theorem finite_order_classification (p : ℕ) (a b : X) (hq : 0 < addOrderOf (a - b)) :
    AllConverge p a b ↔ addOrderOf (a - b) • b = 0 :=
  ⟨finite_order_necessary p a b, finite_order_sufficient p a b hq⟩

end OMA.S_mo_25053.Formalization

/- END SOURCE: modules/Mo25053Finite.lean -/

/- BEGIN SOURCE: modules/Mo25053Birkhoff.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- Imported ATLAS proof, compiled locally against the pinned Mathlib.
This is convergence of auxiliary ergodic averages, not convergence of T-powers. -/
theorem irrational_rotation_birkhoff (d : X) (hd : addOrderOf d = 0)
    (f : X → ℝ) (hf : Integrable f volume) :
    ∀ᵐ x ∂volume, Tendsto (fun n => birkhoffAverage ℝ (fun y => y + d) f n x)
      atTop (𝓝 (∫ y, f y ∂volume)) := by
  let : IsProbabilityMeasure (volume : Measure X) := ⟨by simp [AddCircle.measure_univ]⟩
  exact MathlibExt.Dynamics.Ergodic.BirkhoffWanted.birkhoff_pointwise_ergodic
    (AddCircle.ergodic_add_right.mpr hd) hf

theorem irrational_rotation_birkhoff_memLp (p : ℕ) (hp : 1 ≤ p)
    (d : X) (hd : addOrderOf d = 0) (f : X → ℝ) (hf : MemLp f p volume) :
    ∀ᵐ x ∂volume, Tendsto (fun n => birkhoffAverage ℝ (fun y => y + d) f n x)
      atTop (𝓝 (∫ y, f y ∂volume)) := by
  exact irrational_rotation_birkhoff d hd f (hf.integrable (by exact_mod_cast hp))

/-- Both directions, on a single full-measure set, including real L¹ observations. -/
theorem two_sided_birkhoff (d : X) (hd : addOrderOf d = 0)
    (f : X → ℝ) (hf : Integrable f volume) :
    ∀ᵐ x ∂volume,
      Tendsto (fun n => birkhoffAverage ℝ (fun y => y + d) f n x)
        atTop (𝓝 (∫ y, f y ∂volume)) ∧
      Tendsto (fun n => birkhoffAverage ℝ (fun y => y - d) f n x)
        atTop (𝓝 (∫ y, f y ∂volume)) := by
  have hn : addOrderOf (-d) = 0 := by simpa only [addOrderOf_neg] using hd
  simpa only [sub_eq_add_neg] using
    (irrational_rotation_birkhoff d hd f hf).and
      (irrational_rotation_birkhoff (-d) hn f hf)

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Birkhoff.lean -/

/- BEGIN SOURCE: modules/Mo25053Reduction.lean -/

open MeasureTheory Filter Topology
open scoped ENNReal
namespace OMA.S_mo_25053.Formalization

/-- Symmetric lazy random walk; this auxiliary operator is not a replacement statement. -/
noncomputable def K (d : X) (f : X → ℝ) : X → ℝ :=
  fun x => (f (x + d) + 2 * f x + f (x - d)) / 4

theorem square_centered (a b : X) (f : X → ℝ) (x : X) :
    T a b (T a b f) x = K (a - b) f (x + (a + b)) := by
  unfold T K
  have h₁ : x + (a + b) + (a - b) = x + a + a := by abel_nf
  have h₂ : x + (a + b) - (a - b) = x + b + b := by abel_nf
  have h₃ : x + b + a = x + (a + b) := by abel_nf
  rw [h₁, h₂, h₃, add_assoc x a b]
  ring

theorem even_iterates_centered (a b : X) (f : X → ℝ) (x : X) (n : ℕ) :
    (T a b)^[2 * n] f x = (K (a - b))^[n] f (x + n • (a + b)) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    have he : 2 * (n + 1) = 2 + 2 * n := by omega
    rw [he, Function.iterate_add_apply]
    change T a b (T a b ((T a b)^[2 * n] f)) x = _
    rw [square_centered]
    simp only [K, ih, Function.iterate_succ_apply', succ_nsmul]
    congr 2 <;> congr 1 <;> abel_nf

theorem finite_phase_tendsto {ι : Type*} [Finite ι] (u : ι → ℕ → ℝ) (L : ℝ)
    (h : ∀ i, Tendsto (u i) atTop (𝓝 L)) (phase : ℕ → ι) :
    Tendsto (fun n => u (phase n) n) atTop (𝓝 L) := by
  rw [tendsto_def]
  intro s hs
  have hall : ∀ᶠ n in atTop, ∀ i, u i n ∈ s :=
    eventually_all.mpr (fun i => (h i).eventually hs)
  exact hall.mono (fun n hn => hn (phase n))

theorem tendsto_of_even_odd (u : ℕ → ℝ) (L : ℝ)
    (he : Tendsto (fun n => u (2 * n)) atTop (𝓝 L))
    (ho : Tendsto (fun n => u (2 * n + 1)) atTop (𝓝 L)) :
    Tendsto u atTop (𝓝 L) := by
  rw [Metric.tendsto_atTop] at he ho ⊢
  intro ε hε
  obtain ⟨Ne, he⟩ := he ε hε
  obtain ⟨No, ho⟩ := ho ε hε
  refine ⟨2 * (max Ne No + 1), fun n hn => ?_⟩
  have hdiv : max Ne No ≤ n / 2 := by omega
  have hm : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases hm with hm | hm
  · have hn' : n = 2 * (n / 2) := by omega
    rw [hn']; exact he (n / 2) (le_trans (le_max_left _ _) hdiv)
  · have hn' : n = 2 * (n / 2) + 1 := by omega
    rw [hn']; exact ho (n / 2) (le_trans (le_max_right _ _) hdiv)

/-- Remaining positive analytic lemma. This definition asserts no proof.
Its L¹ hypothesis includes the endpoint needed by the original statement. -/
def SymmetricLazyConvergence : Prop :=
  ∀ d : X, addOrderOf d = 0 → ∀ f : X → ℝ, Integrable f volume →
    ∀ᵐ x ∂volume, Tendsto (fun n => (K d)^[n] f x) atTop (𝓝 (∫ y, f y ∂volume))

theorem even_convergence_of_symmetric (hK : SymmetricLazyConvergence)
    (a b : X) (hd : addOrderOf (a - b) = 0) (hs : FiniteAddOrder (a + b))
    (f : X → ℝ) (hf : Integrable f volume) :
    ∀ᵐ x ∂volume, Tendsto (fun n => (T a b)^[2 * n] f x)
      atTop (𝓝 (∫ y, f y ∂volume)) := by
  obtain ⟨q, hq, hqs⟩ := hs
  have hphase : ∀ᵐ x ∂volume, ∀ i : Fin q,
      Tendsto (fun n => (K (a - b))^[n] f (x + i.val • (a + b)))
        atTop (𝓝 (∫ y, f y ∂volume)) := by
    rw [ae_all_iff]
    intro i
    have hc := hK (a - b) hd f hf
    exact (measurePreserving_add_right (volume : Measure X) (i.val • (a + b))).quasiMeasurePreserving.ae
      (p := fun y => Tendsto (fun n => (K (a - b))^[n] f y)
        atTop (𝓝 (∫ z, f z ∂volume))) hc
  filter_upwards [hphase] with x hx
  have h := finite_phase_tendsto _ _ hx (fun n => (⟨n % q, Nat.mod_lt n hq⟩ : Fin q))
  convert h using 1
  ext n
  rw [even_iterates_centered, nsmul_eq_mod_nsmul n hqs]

/-- CONDITIONAL second branch. The kernel lemma hK is explicit, not an axiom. -/
theorem infinite_finite_sufficient_of_symmetric (hK : SymmetricLazyConvergence)
    (p : ℕ) (hp : 1 ≤ p) (a b : X) (hd : addOrderOf (a - b) = 0)
    (hs : FiniteAddOrder (a + b)) : AllConverge p a b := by
  intro f hf
  have hf1 := hf.integrable (by exact_mod_cast hp : (1 : ℝ≥0∞) ≤ p)
  have he := even_convergence_of_symmetric hK a b hd hs f hf1
  have hea := (measurePreserving_add_right (volume : Measure X) a).quasiMeasurePreserving.ae he
  have heb := (measurePreserving_add_right (volume : Measure X) b).quasiMeasurePreserving.ae he
  filter_upwards [he, hea, heb] with x hx hxa hxb
  refine ⟨∫ y, f y ∂volume, tendsto_of_even_odd _ _ hx ?_⟩
  have h := (hxa.add hxb).div_const 2
  simpa only [Function.iterate_succ_apply', T, add_self_div_two] using h

/-- Remaining negative analytic lemma. No external theorem is assumed globally. -/
def InfiniteInfiniteObstruction : Prop :=
  ∀ p : ℕ, 1 ≤ p → ∀ a b : X, addOrderOf (a - b) = 0 →
    (∀ n : ℕ, 0 < n → n • (a + b) ≠ 0) →
    ∃ f : X → ℝ, MemLp f p volume ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ,
        Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L))

/-- Assembly only: full classification follows from exactly the two residual lemmas.
This is NOT a proof of CorrectedStatement without the explicit hypotheses. -/
theorem classification_of_remaining (hK : SymmetricLazyConvergence)
    (hbad : InfiniteInfiniteObstruction) : CorrectedStatement := by
  intro p hp a b
  change AllConverge p a b ↔ _
  by_cases hd : addOrderOf (a - b) = 0
  · constructor
    · intro hc
      right
      refine ⟨hd, ?_⟩
      by_contra hn
      have hs : ∀ n : ℕ, 0 < n → n • (a + b) ≠ 0 := by
        intro n hn' hz
        exact hn ⟨n, hn', hz⟩
      obtain ⟨f, hf, hnf⟩ := hbad p hp a b hd hs
      exact hnf (hc f hf)
    · rintro (⟨hpos, _⟩ | ⟨_, hs⟩)
      · omega
      · exact infinite_finite_sufficient_of_symmetric hK p hp a b hd hs
  · have hpos : 0 < addOrderOf (a - b) := Nat.pos_of_ne_zero hd
    constructor
    · intro hc
      exact Or.inl ⟨hpos, finite_order_necessary p a b hc⟩
    · rintro (⟨_, hb⟩ | ⟨hz, _⟩)
      · exact finite_order_sufficient p a b hpos hb
      · exact False.elim (hd hz)

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Reduction.lean -/

/- BEGIN SOURCE: modules/Mo25053Weights.lean -/

/-! Centered binomial weights for the symmetric lazy walk. -/
open Filter Topology Finset
namespace OMA.S_mo_25053.Kernel

noncomputable def coeff (n r : ℕ) : ℝ :=
  ((2 * n).choose (n + r) : ℝ) / (4 : ℝ) ^ n

noncomputable def center (n : ℕ) : ℝ := (Nat.centralBinom n : ℝ) / (4 : ℝ) ^ n

lemma coeff_nonneg (n r : ℕ) : 0 ≤ coeff n r := by unfold coeff; positivity
lemma center_nonneg (n : ℕ) : 0 ≤ center n := by unfold center; positivity
lemma coeff_zero (n : ℕ) : coeff n 0 = center n := by simp [coeff, center, Nat.centralBinom]
lemma coeff_outside {n r : ℕ} (h : n < r) : coeff n r = 0 := by
  simp [coeff, Nat.choose_eq_zero_of_lt (show 2 * n < n + r by omega)]
lemma coeff_succ_le (n r : ℕ) : coeff n (r + 1) ≤ coeff n r := by
  unfold coeff
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast (show (2 * n).choose (n + (r + 1)) ≤ (2 * n).choose (n + r) from by
    have h := Nat.choose_succ_right_eq (2 * n) (n + r)
    have hpos : 0 < n + r + 1 := by omega
    have hle : 2 * n - (n + r) ≤ n + r + 1 := by omega
    rw [show n + (r + 1) = n + r + 1 by omega]
    apply Nat.le_of_mul_le_mul_right (c := n + r + 1) _ hpos
    rw [h]
    exact Nat.mul_le_mul_left _ hle)

lemma coeff_le_center (n r : ℕ) : coeff n r ≤ center n := by
  rw [← coeff_zero]
  exact (antitone_nat_of_succ_le (coeff_succ_le n)) (Nat.zero_le r)

lemma center_recurrence (n : ℕ) :
    ((n : ℝ) + 1) * center (n + 1) = ((n : ℝ) + 1 / 2) * center n := by
  have h : ((n : ℝ) + 1) * Nat.centralBinom (n + 1) =
      2 * (2 * (n : ℝ) + 1) * Nat.centralBinom n := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ n
  unfold center
  rw [pow_succ]
  field_simp
  nlinarith [h]

lemma center_sq_bound (n : ℕ) : ((n : ℝ) + 1) * center n ^ 2 ≤ 1 := by
  induction n with
  | zero => norm_num [center]
  | succ n ih =>
    have hn : 0 ≤ (n : ℝ) := Nat.cast_nonneg n
    have hs := congrArg (fun x : ℝ => x ^ 2) (center_recurrence n)
    have hpoly : ((n : ℝ) + 2) * ((n : ℝ) + 1 / 2) ^ 2 ≤ ((n : ℝ) + 1) ^ 3 := by
      nlinarith
    have hb : ((n : ℝ) + 1) ^ 2 * (((n : ℝ) + 2) * center (n + 1) ^ 2) ≤
        ((n : ℝ) + 1) ^ 2 := by
      calc
        _ = (((n : ℝ) + 2) * ((n : ℝ) + 1 / 2) ^ 2) * center n ^ 2 := by
          nlinarith [hs]
        _ ≤ ((n : ℝ) + 1) ^ 3 * center n ^ 2 :=
          mul_le_mul_of_nonneg_right hpoly (sq_nonneg _)
        _ = ((n : ℝ) + 1) ^ 2 * (((n : ℝ) + 1) * center n ^ 2) := by ring
        _ ≤ ((n : ℝ) + 1) ^ 2 * 1 :=
          mul_le_mul_of_nonneg_left ih (sq_nonneg _)
        _ = _ := mul_one _
    have hp : 0 < ((n : ℝ) + 1) ^ 2 := by positivity
    have hcancel : ((n : ℝ) + 2) * center (n + 1) ^ 2 ≤ 1 :=
      (mul_le_mul_iff_right₀ hp).mp (by simpa only [mul_one] using hb)
    simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using hcancel

lemma center_tendsto_zero : Tendsto center atTop (𝓝 0) := by
  have hs : Tendsto (fun n => center n ^ 2) atTop (𝓝 0) := by
    apply squeeze_zero (fun n => sq_nonneg _) (fun n => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    exact (le_div_iff₀ (by positivity : 0 < (n : ℝ) + 1)).mpr
      (by simpa only [mul_comm] using center_sq_bound n)
  have h := Real.continuous_sqrt.continuousAt.tendsto.comp hs
  simpa only [Function.comp_def, Real.sqrt_sq (center_nonneg _), Real.sqrt_zero] using h

lemma coeff_tendsto_zero (r : ℕ) : Tendsto (fun n => coeff n r) atTop (𝓝 0) :=
  squeeze_zero (fun n => coeff_nonneg n r) (fun n => coeff_le_center n r) center_tendsto_zero

noncomputable def weight (n r : ℕ) : ℝ :=
  (2 * (r : ℝ) + 1) * (coeff n r - coeff n (r + 1))

lemma weight_nonneg (n r : ℕ) : 0 ≤ weight n r := by
  exact mul_nonneg (by positivity) (sub_nonneg.mpr (coeff_succ_le n r))

lemma weight_tendsto_zero (r : ℕ) : Tendsto (fun n => weight n r) atTop (𝓝 0) := by
  simpa only [weight, sub_self, mul_zero] using
    (tendsto_const_nhds (x := 2 * (r : ℝ) + 1)).mul
      ((coeff_tendsto_zero r).sub (coeff_tendsto_zero (r + 1)))

end OMA.S_mo_25053.Kernel
/- END SOURCE: modules/Mo25053Weights.lean -/

/- BEGIN SOURCE: modules/Mo25053Binomial.lean -/

open MeasureTheory Filter Topology Finset
namespace OMA.S_mo_25053.Formalization

noncomputable def shiftEnd (d : X) : Module.End ℝ (X → ℝ) where
  toFun f x := f (x + d)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

lemma shiftEnd_pow (d : X) (n : ℕ) (f : X → ℝ) (x : X) :
    (shiftEnd d ^ n) f x = f (x + n • d) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [pow_succ']
    change (shiftEnd d ^ n) f (x + d) = _
    rw [ih, succ_nsmul]
    congr 1
    abel_nf

lemma lazy_binomial (d : X) (n : ℕ) (f : X → ℝ) (x : X) :
    (T d 0)^[n] f x = (1 / (2 : ℝ)) ^ n *
      ∑ k ∈ range (n + 1), (n.choose k : ℝ) * f (x + k • d) := by
  let A : Module.End ℝ (X → ℝ) := (1 / 2 : ℝ) • (shiftEnd d + 1)
  have he : T d 0 = (A : (X → ℝ) → (X → ℝ)) := by
    funext g y
    simp [A, T, shiftEnd, div_eq_mul_inv, add_comm, mul_comm, add_mul]
  rw [he, ← Module.End.pow_apply]
  change (((1 / 2 : ℝ) • (shiftEnd d + 1)) ^ n) f x = _
  rw [smul_pow, (Commute.one_right (shiftEnd d)).add_pow]
  simp only [one_pow, mul_one, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
    LinearMap.sum_apply, Finset.sum_apply, Module.End.mul_apply, Module.End.natCast_apply,
    nsmul_eq_mul, shiftEnd_pow, Pi.mul_apply, Pi.natCast_apply]

lemma centered_binomial (d : X) (n : ℕ) (f : X → ℝ) (x : X) :
    (K d)^[n] f x = (1 / (4 : ℝ)) ^ n *
      ∑ k ∈ range (2 * n + 1), ((2 * n).choose k : ℝ) *
        f (x - n • d + k • d) := by
  have he := even_iterates_centered d 0 f (x - n • d) n
  simp only [sub_zero, add_zero, sub_add_cancel] at he
  rw [← he, lazy_binomial, pow_mul]
  norm_num

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Binomial.lean -/

/- BEGIN SOURCE: modules/Mo25053Summability.lean -/

open Filter Topology Finset
namespace OMA.S_mo_25053.Kernel

/-- Abel summation, with its boundary term explicit. -/
lemma radial_abel (c g : ℕ → ℝ) (n : ℕ) :
    ∑ r ∈ range (n + 1), (c r - c (r + 1)) * (∑ j ∈ range (r + 1), g j) =
    (∑ r ∈ range (n + 1), c r * g r) - c (n + 1) * (∑ j ∈ range (n + 1), g j) := by
  induction n with
  | zero => simp; ring
  | succ n ih =>
    rw [sum_range_succ _ (n + 1), ih, sum_range_succ (fun r => c r * g r) (n + 1),
      sum_range_succ g (n + 1)]
    ring

/-- Positive triangular summation matrices of mass one preserve ordinary scalar limits. -/
lemma positive_matrix_tendsto (w : ℕ → ℕ → ℝ)
    (hw : ∀ n r, 0 ≤ w n r)
    (hmass : ∀ n, ∑ r ∈ range (n + 1), w n r = 1)
    (hcol : ∀ r, Tendsto (fun n => w n r) atTop (𝓝 0))
    (u : ℕ → ℝ) (L : ℝ) (hu : Tendsto u atTop (𝓝 L)) :
    Tendsto (fun n => ∑ r ∈ range (n + 1), w n r * u r) atTop (𝓝 L) := by
  rw [Metric.tendsto_atTop] at hu ⊢
  intro ε hε
  have hε2 : 0 < ε / 2 := by positivity
  obtain ⟨N, hN⟩ := hu (ε / 2) hε2
  have hpref : Tendsto (fun n => ∑ r ∈ range N, w n r * |u r - L|) atTop (𝓝 0) := by
    simpa only [zero_mul, sum_const_zero] using
      tendsto_finsetSum (range N) (fun r _ => (hcol r).mul_const |u r - L|)
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hpref (ε / 2) hε2
  refine ⟨max N M, fun n hn => ?_⟩
  have hNn : N ≤ n + 1 := by omega
  have hsplit (v : ℕ → ℝ) :
      ∑ r ∈ range (n + 1), v r =
      (∑ r ∈ range N, v r) + ∑ r ∈ range (n + 1 - N), v (N + r) := by
    simpa only [Nat.add_sub_of_le hNn] using sum_range_add v N (n + 1 - N)
  have hp : (∑ r ∈ range N, w n r * |u r - L|) < ε / 2 := by
    have h := hM n (le_trans (le_max_right _ _) hn)
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (sum_nonneg (fun r _ => mul_nonneg (hw n r) (abs_nonneg _)))] at h
    exact h
  have ht : (∑ r ∈ range (n + 1 - N), w n (N + r) * |u (N + r) - L|) ≤ ε / 2 := by
    calc
      _ ≤ ∑ r ∈ range (n + 1 - N), w n (N + r) * (ε / 2) := by
        apply sum_le_sum
        intro r _
        exact mul_le_mul_of_nonneg_left
          (le_of_lt (by simpa only [Real.dist_eq] using hN (N + r) (Nat.le_add_right _ _))) (hw n _)
      _ = (∑ r ∈ range (n + 1 - N), w n (N + r)) * (ε / 2) := (sum_mul _ _ _).symm
      _ ≤ 1 * (ε / 2) := by
        apply mul_le_mul_of_nonneg_right _ (le_of_lt hε2)
        have h := hmass n
        rw [hsplit] at h
        have hnonneg : 0 ≤ ∑ r ∈ range N, w n r := sum_nonneg (fun r _ => hw n r)
        linarith
      _ = _ := one_mul _
  rw [Real.dist_eq]
  have he : (∑ r ∈ range (n + 1), w n r * u r) - L =
      ∑ r ∈ range (n + 1), w n r * (u r - L) := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, hmass, one_mul]
  rw [he]
  calc
    _ ≤ ∑ r ∈ range (n + 1), |w n r * (u r - L)| := abs_sum_le_sum_abs _ _
    _ = ∑ r ∈ range (n + 1), w n r * |u r - L| := by
      apply sum_congr rfl
      intro r _
      rw [abs_mul, abs_of_nonneg (hw n r)]
    _ < ε := by rw [hsplit]; linarith

end OMA.S_mo_25053.Kernel
/- END SOURCE: modules/Mo25053Summability.lean -/

/- BEGIN SOURCE: modules/Mo25053Radial.lean -/

open MeasureTheory Filter Topology Finset
namespace OMA.S_mo_25053.Formalization
open Kernel

lemma sum_reflect_pairs (v : ℕ → ℝ) (n : ℕ) :
    ∑ k ∈ range (2 * n + 1), v k =
      v n + ∑ r ∈ range n, (v (n + (r + 1)) + v (n - (r + 1))) := by
  have hl : (∑ k ∈ range n, v k) = ∑ r ∈ range n, v (n - (r + 1)) := by
    rw [← sum_range_reflect v n]
    apply sum_congr rfl
    intro r _
    congr 1
    omega
  rw [show 2 * n + 1 = n + (n + 1) by omega, sum_range_add, hl,
    sum_range_succ' (fun k => v (n + k)), sum_add_distrib, Nat.add_zero]
  ring

noncomputable def shell (d : X) (f : X → ℝ) (x : X) : ℕ → ℝ
  | 0 => f x
  | r + 1 => f (x + (r + 1) • d) + f (x - (r + 1) • d)

noncomputable def intervalAverage (d : X) (f : X → ℝ) (x : X) (r : ℕ) : ℝ :=
  (∑ j ∈ range (r + 1), shell d f x j) / (2 * (r : ℝ) + 1)

lemma radial_binomial (d : X) (n : ℕ) (f : X → ℝ) (x : X) :
    (K d)^[n] f x = ∑ r ∈ range (n + 1), coeff n r * shell d f x r := by
  rw [centered_binomial, sum_reflect_pairs, mul_add, mul_sum, sum_range_succ']
  simp only [shell, sub_add_cancel]
  have hpow : (1 / (4 : ℝ)) ^ n = 1 / (4 : ℝ) ^ n := by rw [div_pow, one_pow]
  rw [hpow]
  have hc : (1 / (4 : ℝ) ^ n) * ((↑((2 * n).choose n) * f x)) = coeff n 0 * f x := by
    simp only [coeff, Nat.add_zero]
    ring
  rw [hc, add_comm]
  congr 1
  apply sum_congr rfl
  intro r hr
  have hrn : r + 1 ≤ n := by simpa using mem_range.mp hr
  have hc' : (2 * n).choose (n - (r + 1)) = (2 * n).choose (n + (r + 1)) :=
    Nat.choose_symm_of_eq_add (by omega)
  have hp : x - n • d + (n + (r + 1)) • d = x + (r + 1) • d := by
    rw [add_nsmul]; abel_nf
  have hm : x - n • d + (n - (r + 1)) • d = x - (r + 1) • d := by
    have he : (n - (r + 1)) • d + (r + 1) • d = n • d := by
      rw [← add_nsmul, Nat.sub_add_cancel hrn]
    rw [← he]
    abel_nf
  rw [hc', hp, hm]
  unfold coeff
  ring

lemma interval_decomposition (d : X) (n : ℕ) (f : X → ℝ) (x : X) :
    (K d)^[n] f x = ∑ r ∈ range (n + 1), weight n r * intervalAverage d f x r := by
  rw [radial_binomial]
  have h := radial_abel (coeff n) (shell d f x) n
  rw [coeff_outside (Nat.lt_succ_self n), zero_mul, sub_zero] at h
  rw [← h]
  apply sum_congr rfl
  intro r _
  unfold weight intervalAverage
  have hp : (2 * (r : ℝ) + 1) ≠ 0 := by positivity
  field_simp

lemma shell_one (d : X) (x : X) (r : ℕ) :
    shell d (fun _ => 1) x r = if r = 0 then 1 else 2 := by
  cases r <;> norm_num [shell]

lemma intervalAverage_one (d : X) (x : X) (r : ℕ) :
    intervalAverage d (fun _ => 1) x r = 1 := by
  have hsum : (∑ j ∈ range (r + 1), shell d (fun _ => 1) x j) = 2 * (r : ℝ) + 1 := by
    rw [sum_range_succ']
    simp [shell]
    ring
  unfold intervalAverage
  rw [hsum, div_self (by positivity)]

lemma K_one (d : X) : K d (fun _ => 1) = (fun _ => 1) := by
  funext x
  norm_num [K]

lemma weights_mass (n : ℕ) : ∑ r ∈ range (n + 1), weight n r = 1 := by
  have h := interval_decomposition (0 : X) n (fun _ => 1) 0
  have hconst : (K (0 : X))^[n] (fun _ => 1) = (fun _ => 1) := by
    clear h
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih, K_one]
  simpa only [hconst, intervalAverage_one, mul_one] using h.symm

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Radial.lean -/

/- BEGIN SOURCE: modules/Mo25053Symmetric.lean -/

open MeasureTheory Filter Topology Finset
open scoped ENNReal
namespace OMA.S_mo_25053.Formalization
open Kernel

lemma shell_sum (d : X) (f : X → ℝ) (x : X) (r : ℕ) :
    (∑ j ∈ range (r + 1), shell d f x j) =
      (∑ j ∈ range (r + 1), f (x + j • d)) +
      (∑ j ∈ range (r + 1), f (x - j • d)) - f x := by
  rw [sum_range_succ', sum_range_succ' (fun j => f (x + j • d)),
    sum_range_succ' (fun j => f (x - j • d))]
  simp only [shell, sum_add_distrib, zero_nsmul, add_zero, sub_zero]
  ring

lemma intervalAverage_eq_birkhoff (d : X) (f : X → ℝ) (x : X) (r : ℕ) :
    intervalAverage d f x r =
      (((r : ℝ) + 1) / (2 * (r : ℝ) + 1)) *
        (birkhoffAverage ℝ (fun y => y + d) f (r + 1) x +
          birkhoffAverage ℝ (fun y => y - d) f (r + 1) x) -
      f x / (2 * (r : ℝ) + 1) := by
  unfold intervalAverage
  rw [shell_sum]
  simp only [birkhoffAverage, birkhoffSum, sub_eq_add_neg, add_right_iterate_apply,
    smul_neg, smul_eq_mul, Nat.cast_add, Nat.cast_one]
  have h₁ : (r : ℝ) + 1 ≠ 0 := by positivity
  have h₂ : 2 * (r : ℝ) + 1 ≠ 0 := by positivity
  field_simp

lemma intervalAverage_tendsto_ae (d : X) (hd : addOrderOf d = 0)
    (f : X → ℝ) (hf : Integrable f volume) :
    ∀ᵐ x ∂volume, Tendsto (intervalAverage d f x) atTop (𝓝 (∫ y, f y ∂volume)) := by
  filter_upwards [two_sided_birkhoff d hd f hf] with x hx
  have hp := hx.1.comp (tendsto_add_atTop_nat 1)
  have hm := hx.2.comp (tendsto_add_atTop_nat 1)
  have hc : Tendsto (fun r : ℕ => ((r : ℝ) + 1) / (2 * (r : ℝ) + 1))
      atTop (𝓝 (1 / 2 : ℝ)) := by
    simpa only [one_mul, add_comm] using
      tendsto_add_mul_div_add_mul_atTop_nhds (1 : ℝ) 1 1 (by norm_num : (2 : ℝ) ≠ 0)
  have hz : Tendsto (fun r : ℕ => f x / (2 * (r : ℝ) + 1)) atTop (𝓝 0) := by
    simpa only [zero_mul, add_zero, zero_div, add_comm] using
      tendsto_add_mul_div_add_mul_atTop_nhds (f x) 1 0 (by norm_num : (2 : ℝ) ≠ 0)
  have h := (hc.mul (hp.add hm)).sub hz
  convert h using 1
  · funext r
    exact intervalAverage_eq_birkhoff d f x r
  · congr 1
    ring

/-- COMPLETE analytic positive lemma, including real L¹ functions. -/
theorem symmetricLazyConvergence : SymmetricLazyConvergence := by
  intro d hd f hf
  filter_upwards [intervalAverage_tendsto_ae d hd f hf] with x hx
  have h := positive_matrix_tendsto weight weight_nonneg weights_mass weight_tendsto_zero
    (intervalAverage d f x) (∫ y, f y ∂volume) hx
  simpa only [← interval_decomposition] using h

/-- COMPLETE second branch of the requested classification, including p=1. -/
theorem infinite_finite_sufficient (p : ℕ) (hp : 1 ≤ p) (a b : X)
    (hd : addOrderOf (a - b) = 0) (hs : FiniteAddOrder (a + b)) : AllConverge p a b :=
  infinite_finite_sufficient_of_symmetric symmetricLazyConvergence p hp a b hd hs

/-- COMPLETE sufficiency direction of the unchanged classification. -/
theorem corrected_sufficient (p : ℕ) (hp : 1 ≤ p) (a b : X)
    (h : RotationCondition a b) : AllConverge p a b := by
  rcases h with ⟨hq, hb⟩ | ⟨hd, hs⟩
  · exact finite_order_sufficient p a b hq hb
  · exact infinite_finite_sufficient p hp a b hd hs


theorem classification_of_obstruction (hbad : InfiniteInfiniteObstruction) : CorrectedStatement :=
  classification_of_remaining symmetricLazyConvergence hbad

end OMA.S_mo_25053.Formalization

/- END SOURCE: modules/Mo25053Symmetric.lean -/

/- BEGIN SOURCE: modules/Mo25053LocalSpectral.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- A sequential form of the LOCAL spectral blow-up used by Conze--Lin 3.1.
In particular, approaching 1 is part of the definition. -/
def LocalSpectralBlowup (z : ℕ → ℂ) : Prop :=
  Tendsto z atTop (𝓝 1) ∧
    Tendsto (fun j => ‖1 - z j‖ / (1 - ‖z j‖)) atTop atTop

/-- First-order nonzero tangential motion, with a quadratic radial defect,
implies the local condition. This is analysis only, not a sweeping-out theorem. -/
theorem local_spectral_of_tangent (z : ℕ → ℂ) (t : ℕ → ℝ) (v : ℂ) (C : ℝ)
    (ht : ∀ j, 0 < t j) (ht0 : Tendsto t atTop (𝓝 0))
    (hv : v ≠ 0) (hz : ∀ j, ‖z j‖ < 1)
    (hfirst : Tendsto (fun j => (1 - z j) / (t j : ℂ)) atTop (𝓝 v))
    (hrad : ∀ j, 1 - ‖z j‖ ≤ C * (t j) ^ 2) : LocalSpectralBlowup z := by
  have htne : ∀ j, (t j : ℂ) ≠ 0 := fun j => Complex.ofReal_ne_zero.mpr (ne_of_gt (ht j))
  have htc : Tendsto (fun j => (t j : ℂ)) atTop (𝓝 0) := by
    exact_mod_cast (Complex.continuous_ofReal.continuousAt.tendsto.comp ht0)
  have hprod := htc.mul hfirst
  have hsub : Tendsto (fun j => 1 - z j) atTop (𝓝 0) := by
    simpa only [zero_mul, mul_div_cancel₀ _ (htne _)] using hprod
  have hz1 : Tendsto z atTop (𝓝 1) := by
    simpa only [sub_zero, sub_sub_cancel] using hsub.const_sub 1
  have hn : Tendsto (fun j => ‖1 - z j‖ / t j) atTop (𝓝 ‖v‖) := by
    have h := hfirst.norm
    simpa only [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (ht _)] using h
  have hd0 : Tendsto (fun j => (1 - ‖z j‖) / t j) atTop (𝓝 0) := by
    have hbound : ∀ j, (1 - ‖z j‖) / t j ≤ C * t j := by
      intro j
      apply (div_le_iff₀ (ht j)).mpr
      nlinarith [hrad j]
    exact squeeze_zero (fun j => le_of_lt (div_pos (sub_pos.mpr (hz j)) (ht j)))
      hbound (by simpa using ht0.const_mul C)
  have hdGT : Tendsto (fun j => (1 - ‖z j‖) / t j) atTop (𝓝[>] 0) := by
    exact tendsto_nhdsWithin_iff.mpr ⟨hd0,
      Eventually.of_forall (fun j => div_pos (sub_pos.mpr (hz j)) (ht j))⟩
  have hi := tendsto_inv_nhdsGT_zero.comp hdGT
  have hr := hn.pos_mul_atTop (norm_pos_iff.mpr hv) hi
  refine ⟨hz1, hr.congr (fun j => ?_)⟩
  have htn : t j ≠ 0 := ne_of_gt (ht j)
  have hdn : 1 - ‖z j‖ ≠ 0 := ne_of_gt (sub_pos.mpr (hz j))
  dsimp
  field_simp

noncomputable def twoPointMultiplier (a b : X) (k : ℕ) : ℂ :=
  (chi k a + chi k b) / 2

def TwoPointLocalCondition (a b : X) : Prop :=
  ∃ k : ℕ → ℕ, (∀ j, k j ≠ 0) ∧ LocalSpectralBlowup (fun j => twoPointMultiplier a b (k j))

/-- The given tangent estimates for actual frequencies establish the LOCAL condition.
The existence of these frequencies is not asserted here. -/
theorem twoPoint_local_of_tangent (a b : X) (hd : addOrderOf (a - b) = 0)
    (k : ℕ → ℕ) (hk : ∀ j, k j ≠ 0) (t : ℕ → ℝ) (v : ℂ) (C : ℝ)
    (ht : ∀ j, 0 < t j) (ht0 : Tendsto t atTop (𝓝 0)) (hv : v ≠ 0)
    (hfirst : Tendsto (fun j => (1 - twoPointMultiplier a b (k j)) / (t j : ℂ))
      atTop (𝓝 v))
    (hrad : ∀ j, 1 - ‖twoPointMultiplier a b (k j)‖ ≤ C * (t j) ^ 2) :
    TwoPointLocalCondition a b := by
  refine ⟨k, hk, local_spectral_of_tangent _ t v C ht ht0 hv ?_ hfirst hrad⟩
  intro j
  exact multiplier_strict a b hd (k j) (hk j)

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053LocalSpectral.lean -/

/- BEGIN SOURCE: modules/Mo25053ObstructionBridge.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- Only the oscillation witness needed here, weaker than the full SSO property. -/
def IndicatorOscillation (a b : X) : Prop :=
  ∃ B : Set X, MeasurableSet B ∧
    ∀ᵐ x ∂volume,
      (∃ᶠ n in atTop, (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x < 1 / 4) ∧
      (∃ᶠ n in atTop, 3 / 4 < (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x)

lemma not_tendsto_of_oscillation (u : ℕ → ℝ)
    (hlow : ∃ᶠ n in atTop, u n < 1 / 4)
    (hhigh : ∃ᶠ n in atTop, 3 / 4 < u n) :
    ¬ ∃ L : ℝ, Tendsto u atTop (𝓝 L) := by
  rintro ⟨L, hL⟩
  have h₁ : L ≤ 1 / 4 := le_of_tendsto_of_frequently hL (hlow.mono (fun _ h => h.le))
  have h₂ : 3 / 4 ≤ L := le_of_tendsto_of_tendsto_of_frequently
    tendsto_const_nhds hL (hhigh.mono (fun _ h => h.le))
  linarith

/-- A single bounded measurable indicator yields a counterexample for every natural p,
in particular the original endpoint p=1. -/
theorem indicator_counterexample (p : ℕ) (a b : X) (h : IndicatorOscillation a b) :
    ∃ f : X → ℝ, MemLp f p volume ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ,
        Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L)) := by
  obtain ⟨B, hB, hosc⟩ := h
  refine ⟨B.indicator (fun _ => (1 : ℝ)), ?_, ?_⟩
  · exact (memLp_const (1 : ℝ)).indicator hB
  · intro hc
    obtain ⟨x, hx, hxc⟩ := (hosc.and hc).exists
    exact not_tendsto_of_oscillation _ hx.1 hx.2 hxc

/-- Unproved geometric input from the closed cyclic subgroup of (a-b,a+b).
This is a proposition definition, not an axiom or a theorem. -/
def TangentFrequencyExistence : Prop :=
  ∀ a b : X, addOrderOf (a - b) = 0 →
    (∀ n : ℕ, 0 < n → n • (a + b) ≠ 0) →
    ∃ (k : ℕ → ℕ) (t : ℕ → ℝ) (v : ℂ) (C : ℝ),
      (∀ j, k j ≠ 0) ∧ (∀ j, 0 < t j) ∧ Tendsto t atTop (𝓝 0) ∧ v ≠ 0 ∧
      Tendsto (fun j => (1 - twoPointMultiplier a b (k j)) / (t j : ℂ)) atTop (𝓝 v) ∧
      (∀ j, 1 - ‖twoPointMultiplier a b (k j)‖ ≤ C * (t j) ^ 2)

/-- Unproved two-point special case of the local spectral sweeping-out implication.
It is not available as a Lean theorem in this bundle. -/
def TwoPointSweepingCriterion : Prop :=
  ∀ a b : X, addOrderOf (a - b) = 0 → TwoPointLocalCondition a b → IndicatorOscillation a b

/-- Assembly of the third branch, with both unproved inputs explicit. -/
theorem obstruction_of_geometric_and_sweeping
    (hgeom : TangentFrequencyExistence) (hsweep : TwoPointSweepingCriterion) :
    InfiniteInfiniteObstruction := by
  intro p _ a b hd hs
  obtain ⟨k, t, v, C, hk, ht, ht0, hv, hfirst, hrad⟩ := hgeom a b hd hs
  have hlocal := twoPoint_local_of_tangent a b hd k hk t v C ht ht0 hv hfirst hrad
  exact indicator_counterexample p a b (hsweep a b hd hlocal)

/-- Conditional assembly only. The two geometric/sweeping inputs remain unproved. -/
theorem classification_of_geometric_and_sweeping
    (hgeom : TangentFrequencyExistence) (hsweep : TwoPointSweepingCriterion) :
    CorrectedStatement :=
  classification_of_obstruction (obstruction_of_geometric_and_sweeping hgeom hsweep)

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053ObstructionBridge.lean -/

/- BEGIN SOURCE: modules/Mo25053Markov.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

lemma T_mono (a b : X) {f g : X → ℝ} (h : ∀ x, f x ≤ g x) :
    ∀ x, T a b f x ≤ T a b g x := by
  intro x
  dsimp [T]
  linarith [h (x + a), h (x + b)]

lemma iterate_mono (a b : X) {f g : X → ℝ} (h : ∀ x, f x ≤ g x) (n : ℕ) :
    ∀ x, (T a b)^[n] f x ≤ (T a b)^[n] g x := by
  induction n with
  | zero => exact h
  | succ n ih => simpa only [Function.iterate_succ_apply'] using T_mono a b ih

lemma iterate_bounds (a b : X) {f : X → ℝ} (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    (n : ℕ) : ∀ x, 0 ≤ (T a b)^[n] f x ∧ (T a b)^[n] f x ≤ 1 := by
  induction n with
  | zero => exact hf
  | succ n ih =>
    intro x
    simp only [Function.iterate_succ_apply', T]
    constructor <;> linarith [ih (x + a), ih (x + b)]

lemma T_integrable (a b : X) {f : X → ℝ} (hf : Integrable f volume) :
    Integrable (T a b f) volume := by
  exact ((measurePreserving_add_right volume a).integrable_comp_of_integrable hf |>.add
    ((measurePreserving_add_right volume b).integrable_comp_of_integrable hf)).div_const 2

lemma integral_T (a b : X) {f : X → ℝ} (hf : Integrable f volume) :
    ∫ x, T a b f x ∂volume = ∫ x, f x ∂volume := by
  have ha := (measurePreserving_add_right volume a).integrable_comp_of_integrable hf
  have hb := (measurePreserving_add_right volume b).integrable_comp_of_integrable hf
  change Integrable (fun x => f (x + a)) volume at ha
  change Integrable (fun x => f (x + b)) volume at hb
  simp only [T, integral_div]
  rw [integral_add ha hb, integral_add_right_eq_self, integral_add_right_eq_self]
  ring

lemma iterate_integrable (a b : X) {f : X → ℝ} (hf : Integrable f volume) (n : ℕ) :
    Integrable ((T a b)^[n] f) volume := by
  induction n with
  | zero => exact hf
  | succ n ih => simpa only [Function.iterate_succ_apply'] using T_integrable a b ih

lemma integral_iterate (a b : X) {f : X → ℝ} (hf : Integrable f volume) (n : ℕ) :
    ∫ x, (T a b)^[n] f x ∂volume = ∫ x, f x ∂volume := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', integral_T a b (iterate_integrable a b hf n), ih]

lemma indicator_bounds (B : Set X) (x : X) :
    0 ≤ B.indicator (fun _ => (1 : ℝ)) x ∧ B.indicator (fun _ => (1 : ℝ)) x ≤ 1 := by
  by_cases hx : x ∈ B <;> simp [hx]

/-- A small fixed set with a.e. recurrent high values already obstructs a.e. convergence.
No lower oscillation or strong sweeping-out theorem is assumed. -/
theorem not_ae_converge_of_small_frequently_high (a b : X) (B : Set X)
    (hB : MeasurableSet B) (hsmall : volume.real B < 3 / 4)
    (hhigh : ∀ᵐ x ∂volume, ∃ᶠ n in atTop,
      3 / 4 < (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x) :
    ¬ (∀ᵐ x ∂volume, ∃ L : ℝ, Tendsto
      (fun n : ℕ => (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x) atTop (𝓝 L)) := by
  classical
  intro hc
  let f := B.indicator (fun _ => (1 : ℝ))
  let F := fun n : ℕ => (T a b)^[n] f
  let L := fun x => if h : ∃ l : ℝ, Tendsto (fun n => F n x) atTop (𝓝 l)
    then h.choose else 0
  have hlim : ∀ᵐ x ∂volume, Tendsto (fun n => F n x) atTop (𝓝 (L x)) := by
    filter_upwards [hc] with x hx
    have hx' : ∃ l : ℝ, Tendsto (fun n => F n x) atTop (𝓝 l) := hx
    dsimp only [L]
    rw [dif_pos hx']
    exact hx'.choose_spec
  have hf : Integrable f volume := (integrable_const (1 : ℝ)).indicator hB
  have hF (n : ℕ) : Integrable (F n) volume := iterate_integrable a b hf n
  have hb (n : ℕ) (x : X) : 0 ≤ F n x ∧ F n x ≤ 1 :=
    iterate_bounds a b (indicator_bounds B) n x
  have hLb : ∀ᵐ x ∂volume, 0 ≤ L x ∧ L x ≤ 1 := by
    filter_upwards [hlim] with x hx
    exact ⟨ge_of_tendsto hx (Eventually.of_forall (fun n => (hb n x).1)),
      le_of_tendsto hx (Eventually.of_forall (fun n => (hb n x).2))⟩
  have hLm : AEStronglyMeasurable L volume :=
    aestronglyMeasurable_of_tendsto_ae atTop (fun n => (hF n).aestronglyMeasurable) hlim
  have hLi : Integrable L volume :=
    (MemLp.of_bound hLm 1 (hLb.mono (fun _ h => by simpa [Real.norm_eq_abs, abs_of_nonneg h.1] using h.2)) :
      MemLp L 1 volume).integrable le_rfl
  have hi := tendsto_integral_of_dominated_convergence (fun _ : X => (1 : ℝ))
    (fun n => (hF n).aestronglyMeasurable) (integrable_const 1)
    (fun n => Eventually.of_forall (fun x => by
      simpa [Real.norm_eq_abs, abs_of_nonneg (hb n x).1] using (hb n x).2)) hlim
  have heq : ∫ x, L x ∂volume = volume.real B := by
    have hconst : ∀ n, ∫ x, F n x ∂volume = volume.real B := by
      intro n
      rw [integral_iterate a b hf]
      exact integral_indicator_one hB
    simp only [hconst] at hi
    exact (tendsto_nhds_unique hi tendsto_const_nhds)
  have hlarge : ∀ᵐ x ∂volume, (3 / 4 : ℝ) ≤ L x := by
    filter_upwards [hlim, hhigh] with x hx hh
    exact le_of_tendsto_of_tendsto_of_frequently tendsto_const_nhds hx
      (hh.mono (fun _ h => h.le))
  have hmono := integral_mono_ae (integrable_const (3 / 4 : ℝ)) hLi hlarge
  have hvol : volume.real (Set.univ : Set X) = 1 := by
    simp [Measure.real, AddCircle.measure_univ]
  simp only [integral_const, hvol, smul_eq_mul, one_mul, heq] at hmono
  linarith

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Markov.lean -/

/- BEGIN SOURCE: modules/Mo25053SweepUnion.lean -/

open MeasureTheory Filter Topology
open scoped ENNReal NNReal
namespace OMA.S_mo_25053.Formalization

/-- The finite-time small-set covering conclusion used from the CL argument.
Only the level 3/4 is needed. The time may depend on the point. -/
def SmallSetCover (a b : X) : Prop :=
  ∀ ε : ℝ≥0∞, 0 < ε → ∃ A : Set X, MeasurableSet A ∧ volume A ≤ ε ∧
    ∀ x, ∃ n : ℕ, 3 / 4 < (T a b)^[n] (A.indicator (fun _ => (1 : ℝ))) x

/-- Summable small sets eventually vanish at each fixed iterate, almost everywhere. -/
lemma ae_eventually_iterate_indicator_zero (a b : X) (A : ℕ → Set X)
    (hsum : (∑' j, volume (A j)) ≠ ∞) (n : ℕ) :
    ∀ᵐ x ∂volume, ∀ᶠ j in atTop,
      (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x = 0 := by
  induction n with
  | zero =>
    filter_upwards [ae_eventually_notMem hsum] with x hx
    exact hx.mono (fun j hj => by simp [hj])
  | succ n ih =>
    have ha := (measurePreserving_add_right (volume : Measure X) a).quasiMeasurePreserving.ae
      (p := fun x => ∀ᶠ j in atTop,
        (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x = 0) ih
    have hb := (measurePreserving_add_right (volume : Measure X) b).quasiMeasurePreserving.ae
      (p := fun x => ∀ᶠ j in atTop,
        (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x = 0) ih
    filter_upwards [ha, hb] with x hxa hxb
    filter_upwards [hxa, hxb] with j hja hjb
    simp [Function.iterate_succ_apply', T, hja, hjb]

lemma indicator_mono_set {A B : Set X} (h : A ⊆ B) (x : X) :
    A.indicator (fun _ => (1 : ℝ)) x ≤ B.indicator (fun _ => (1 : ℝ)) x := by
  by_cases ha : x ∈ A
  · simp [ha, h ha]
  · simp only [Set.indicator_of_notMem ha]
    exact (indicator_bounds B x).1

/-- A countable union converts the finite-time covers into recurrent high values for
one fixed indicator. The removal of every finite time window is proved here. -/
theorem union_frequently_high (a b : X) (A : ℕ → Set X)
    (hsum : (∑' j, volume (A j)) ≠ ∞)
    (hcover : ∀ j x, ∃ n : ℕ,
      3 / 4 < (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x) :
    ∀ᵐ x ∂volume, ∃ᶠ n in atTop,
      3 / 4 < (T a b)^[n] ((⋃ j, A j).indicator (fun _ => (1 : ℝ))) x := by
  have hz : ∀ᵐ x ∂volume, ∀ n : ℕ, ∀ᶠ j in atTop,
      (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x = 0 :=
    ae_all_iff.2 (ae_eventually_iterate_indicator_zero a b A hsum)
  filter_upwards [hz] with x hx
  rw [frequently_atTop]
  intro N
  have hfinite : ∀ᶠ j in atTop, ∀ n ∈ Finset.range (N + 1),
      (T a b)^[n] ((A j).indicator (fun _ => (1 : ℝ))) x = 0 :=
    (eventually_all_finite (Finset.finite_toSet _)).2 (fun n _ => hx n)
  obtain ⟨j, hj⟩ := hfinite.exists
  obtain ⟨n, hn⟩ := hcover j x
  have hgt : N < n := by
    by_contra h
    have hz := hj n (Finset.mem_range.mpr (by omega))
    rw [hz] at hn
    norm_num at hn
  refine ⟨n, hgt.le, hn.trans_le ?_⟩
  exact iterate_mono a b (indicator_mono_set (Set.subset_iUnion A j)) n x

/-- The actual counterexample uses a single set of measure at most 1/8. -/
theorem smallSetCover_fixed_indicator (a b : X) (h : SmallSetCover a b) :
    ∃ B : Set X, MeasurableSet B ∧ volume B ≤ (1 / 8 : ℝ≥0∞) ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ, Tendsto
        (fun n : ℕ => (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x) atTop (𝓝 L)) := by
  classical
  let ε := fun j : ℕ => (1 / 16 : ℝ≥0∞) * (1 / 2) ^ j
  have hε (j : ℕ) : 0 < ε j := by
    dsimp [ε]
    exact ENNReal.mul_pos (by norm_num) (pow_ne_zero _ (by norm_num))
  choose A hAm hAs hAc using fun j => h (ε j) (hε j)
  have hsumε : (∑' j, ε j) = (1 / 8 : ℝ≥0∞) := by
    simp only [ε, ENNReal.tsum_mul_left, ENNReal.tsum_geometric]
    norm_num
    apply (ENNReal.toReal_eq_toReal_iff' (by finiteness) (by finiteness)).mp
    norm_num
  have hsum : (∑' j, volume (A j)) ≤ (1 / 8 : ℝ≥0∞) := by
    rw [← hsumε]
    exact ENNReal.tsum_le_tsum hAs
  have hfinite : (∑' j, volume (A j)) ≠ ∞ := ne_top_of_le_ne_top (by norm_num) hsum
  let B := ⋃ j, A j
  have hB : MeasurableSet B := MeasurableSet.iUnion hAm
  have hBsize : volume B ≤ (1 / 8 : ℝ≥0∞) := (measure_iUnion_le A).trans hsum
  refine ⟨B, hB, hBsize, not_ae_converge_of_small_frequently_high a b B hB ?_
    (union_frequently_high a b A hfinite hAc)⟩
  have hreal := ENNReal.toReal_mono (by norm_num : (1 / 8 : ℝ≥0∞) ≠ ∞) hBsize
  norm_num only [ENNReal.toReal_div, ENNReal.toReal_one, ENNReal.toReal_ofNat] at hreal
  change (volume B).toReal < 3 / 4
  linarith

/-- The same fixed set is a counterexample simultaneously for every natural p. -/
theorem smallSetCover_counterexample (a b : X) (h : SmallSetCover a b) :
    ∃ B : Set X, MeasurableSet B ∧
      (∀ p : ℕ, MemLp (B.indicator (fun _ => (1 : ℝ))) p volume) ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ, Tendsto
        (fun n : ℕ => (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x) atTop (𝓝 L)) := by
  obtain ⟨B, hB, _, hn⟩ := smallSetCover_fixed_indicator a b h
  exact ⟨B, hB, fun _ => (memLp_const (1 : ℝ)).indicator hB, hn⟩

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053SweepUnion.lean -/

/- BEGIN SOURCE: modules/Mo25053Concentration.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

lemma iterate_affine (a b : X) (c r : ℝ) (f : X → ℝ) (n : ℕ) (x : X) :
    (T a b)^[n] (fun y => c + r * f y) x = c + r * (T a b)^[n] f x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', T, ih]
    ring

lemma iterate_TC_mul (a b : X) (f : X → ℂ) (w : ℂ) (n : ℕ) (x : X) :
    (TC a b)^[n] (fun y => f y * w) x = (TC a b)^[n] f x * w := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', TC, ih]
    ring

lemma unit_distance_sq (u w : ℂ) (hu : ‖u‖ = 1) (hw : ‖w‖ = 1) :
    ‖u - w‖ ^ 2 = 2 - 2 * (u * star w).re := by
  rw [Complex.sq_norm, Complex.normSq_sub, Complex.normSq_eq_norm_sq,
    Complex.normSq_eq_norm_sq, hu, hw]
  norm_num

/-- Exact second moment of a two-point convolution around a unit complex point. -/
theorem iterate_character_second_moment (a b : X) (k n : ℕ) (x : X) (w : ℂ)
    (hw : ‖w‖ = 1) :
    (T a b)^[n] (fun y => ‖chi k y - w‖ ^ 2) x =
      2 - 2 * (twoPointMultiplier a b k ^ n * chi k x * star w).re := by
  have heq : (fun y : X => ‖chi k y - w‖ ^ 2) =
      (fun y => 2 + (-2) * (chi k y * star w).re) := by
    funext y
    rw [unit_distance_sq _ _ (chi_norm k y) hw]
    ring
  rw [heq, iterate_affine, ← iterate_re, iterate_TC_mul, iterate_chi]
  dsimp [twoPointMultiplier]
  ring

/-- Chebyshev's pointwise bound after averaging, with a moving unit center.
This is the concentration estimate used in the finite-cover step of CL. -/
theorem indicator_arc_lower_bound (a b : X) (k n : ℕ) (x : X) (w : ℂ)
    (hw : ‖w‖ = 1) (δ : ℝ) (hδ : 0 < δ) (hcenter : ‖w - 1‖ ≤ δ) :
    1 - (2 - 2 * (twoPointMultiplier a b k ^ n * chi k x * star w).re) / δ ^ 2 ≤
      (T a b)^[n] (({y : X | ‖chi k y - 1‖ < 2 * δ}).indicator
        (fun _ => (1 : ℝ))) x := by
  let A := {y : X | ‖chi k y - 1‖ < 2 * δ}
  have hpoint (y : X) : 1 + (-(1 / δ ^ 2)) * ‖chi k y - w‖ ^ 2 ≤
      A.indicator (fun _ => (1 : ℝ)) y := by
    by_cases hy : y ∈ A
    · simp only [Set.indicator_of_mem hy]
      have : 0 ≤ ‖chi k y - w‖ ^ 2 / δ ^ 2 := div_nonneg (sq_nonneg _) (sq_nonneg _)
      simpa only [div_eq_mul_inv, one_mul, mul_one, neg_mul, sub_eq_add_neg, mul_comm] using
        (sub_le_self (1 : ℝ) this)
    · have hout : 2 * δ ≤ ‖chi k y - 1‖ := le_of_not_gt hy
      have htri : ‖chi k y - 1‖ ≤ ‖chi k y - w‖ + ‖w - 1‖ := by
        simpa only [sub_add_sub_cancel] using norm_add_le (chi k y - w) (w - 1)
      have hdist : δ ≤ ‖chi k y - w‖ := by linarith
      have hsq : δ ^ 2 ≤ ‖chi k y - w‖ ^ 2 := sq_le_sq₀ hδ.le (norm_nonneg _) |>.2 hdist
      have hratio : 1 ≤ ‖chi k y - w‖ ^ 2 / δ ^ 2 := (le_div_iff₀ (sq_pos_of_pos hδ)).2 (by simpa using hsq)
      simp only [Set.indicator_of_notMem hy]
      simpa only [div_eq_mul_inv, one_mul, mul_one, neg_mul, sub_eq_add_neg, mul_comm] using
        (sub_nonpos.mpr hratio)
  have hm := iterate_mono a b hpoint n x
  rw [iterate_affine, iterate_character_second_moment a b k n x w hw] at hm
  dsimp [A] at hm
  change 1 + (-(1 / δ ^ 2)) * (2 - 2 * (twoPointMultiplier a b k ^ n * chi k x * star w).re) ≤ _ at hm
  convert hm using 1
  ring

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Concentration.lean -/

/- BEGIN SOURCE: modules/Mo25053SmallArcs.lean -/

open MeasureTheory Filter Topology
open scoped ENNReal
namespace OMA.S_mo_25053.Formalization

noncomputable def characterArc (k : ℕ) (r : ℝ) : Set X :=
  {y | ‖chi k y - 1‖ < r}

lemma characterArc_measurable (k : ℕ) (r : ℝ) : MeasurableSet (characterArc k r) :=
  (isOpen_lt ((chi_continuous k).sub continuous_const).norm continuous_const).measurableSet

lemma measure_characterArc (k : ℕ) (hk : k ≠ 0) (r : ℝ) :
    volume (characterArc k r) = volume (characterArc 1 r) := by
  have hp : MeasurePreserving (fun y : X => k • y) volume volume := by
    simpa only [natCast_zsmul] using
      (Measure.measurePreserving_zsmul (volume : Measure X) (n := (k : ℤ)) (by exact_mod_cast hk))
  have heq : characterArc k r = (fun y : X => k • y) ⁻¹' characterArc 1 r := by
    ext y
    simp [characterArc, chi]
  rw [heq]
  exact hp.measure_preimage (characterArc_measurable 1 r).nullMeasurableSet

/-- A radius chosen independently of the nonzero character makes every pulled-back
arc small. This uses Haar preservation and continuity from above, not an unproved
formula for arc length. -/
theorem exists_small_characterArc (ε : ℝ≥0∞) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ k : ℕ, k ≠ 0 → volume (characterArc k (2 * δ)) ≤ ε := by
  let r := fun j : ℕ => (1 : ℝ) / (j + 1)
  let A := fun j => characterArc 1 (r j)
  have hm : Antitone A := by
    intro i j hij x hx
    change ‖chi 1 x - 1‖ < (1 : ℝ) / (i + 1)
    change ‖chi 1 x - 1‖ < (1 : ℝ) / (j + 1) at hx
    exact lt_of_lt_of_le hx (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hij 1))
  have heq : (⋂ j, A j) = ({0} : Set X) := by
    ext x
    simp only [Set.mem_iInter, Set.mem_singleton_iff]
    constructor
    · intro hx
      have hnorm : ‖chi 1 x - 1‖ = 0 := by
        by_contra hne
        obtain ⟨j, hj⟩ := exists_nat_one_div_lt (lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne))
        exact (hx j).not_ge hj.le
      have hc : chi 1 x = 1 := sub_eq_zero.mp (norm_eq_zero.mp hnorm)
      simpa using (chi_eq_one_iff 1 x).mp hc
    · rintro rfl j
      change ‖chi 1 0 - 1‖ < r j
      simp only [chi, nsmul_zero, AddCircle.toCircle_zero, Circle.coe_one, sub_self, norm_zero]
      dsimp [r]
      positivity
  have ht := tendsto_measure_iInter_atTop
    (fun j => (characterArc_measurable 1 (r j)).nullMeasurableSet) hm
    (⟨0, measure_ne_top _ _⟩ : ∃ j, volume (A j) ≠ ∞)
  have hz : volume ({0} : Set X) = 0 := by
    rw [← Metric.closedBall_zero, AddCircle.volume_closedBall]
    norm_num
  rw [heq, hz] at ht
  obtain ⟨j, hj⟩ := (ht.eventually_lt_const hε).exists
  refine ⟨r j / 2, by dsimp [r]; positivity, ?_⟩
  intro k hk
  rw [show 2 * (r j / 2) = r j by ring, measure_characterArc k hk]
  exact hj.le

/-- A precise intermediate certificate for CL's finite-cover argument. The last
inequality controls radial loss for the covering time. -/
def PhaseCoverCertificate (a b : X) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ k : ℕ, k ≠ 0 ∧
    ∀ x : X, ∃ (n : ℕ) (w : ℂ), ‖w‖ = 1 ∧ ‖w - 1‖ ≤ δ ∧
      2 - 2 * (twoPointMultiplier a b k ^ n * chi k x * star w).re < δ ^ 2 / 4

/-- Everything after the phase/radial certificate is now proved: choose a small arc
and apply the exact two-point concentration inequality. -/
theorem smallSetCover_of_phaseCertificate (a b : X) (h : PhaseCoverCertificate a b) :
    SmallSetCover a b := by
  intro ε hε
  obtain ⟨δ, hδ, hsmall⟩ := exists_small_characterArc ε hε
  obtain ⟨k, hk, hc⟩ := h δ hδ
  refine ⟨characterArc k (2 * δ), characterArc_measurable _ _, hsmall k hk, ?_⟩
  intro x
  obtain ⟨n, w, hw, hcenter, hloss⟩ := hc x
  refine ⟨n, lt_of_lt_of_le ?_ (indicator_arc_lower_bound a b k n x w hw δ hδ hcenter)⟩
  have hratio : (2 - 2 * (twoPointMultiplier a b k ^ n * chi k x * star w).re) / δ ^ 2 < 1 / 4 :=
    (div_lt_iff₀ (sq_pos_of_pos hδ)).2 (by nlinarith)
  linarith

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053SmallArcs.lean -/

/- BEGIN SOURCE: modules/Mo25053PhaseCover.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

noncomputable def phase (t : ℝ) : ℂ := Complex.exp ((t : ℂ) * Complex.I)

lemma phase_norm (t : ℝ) : ‖phase t‖ = 1 := by simp [phase, Complex.norm_exp]
lemma phase_add (s t : ℝ) : phase (s + t) = phase s * phase t := by
  simp only [phase, Complex.ofReal_add, add_mul, Complex.exp_add]
lemma phase_pow (t : ℝ) (n : ℕ) : phase t ^ n = phase (n * t) := by
  simp only [phase, Complex.ofReal_mul, Complex.ofReal_natCast, ← Complex.exp_nat_mul, mul_assoc]
lemma phase_star (t : ℝ) : star (phase t) = phase (-t) := by
  change (starRingEnd ℂ) (Complex.exp _) = Complex.exp _
  rw [← Complex.exp_conj]
  congr 1
  simp [mul_comm]
lemma phase_dist_one (t : ℝ) : ‖phase t - 1‖ ≤ |t| := by
  simpa only [phase, mul_comm, Real.norm_eq_abs] using
    (Real.norm_exp_I_mul_ofReal_sub_one_le (x := t))

/-- Quantitative finite coverage of the circle by powers of a small positive phase.
The selected time satisfies n θ ≤ 2π + θ. -/
lemma positive_phase_cover (θ : ℝ) (hθ : 0 < θ) (u : ℂ) (hu : ‖u‖ = 1) :
    ∃ n : ℕ, (n : ℝ) * θ ≤ 2 * Real.pi + θ ∧
      ‖phase θ ^ n * u - 1‖ ≤ θ := by
  let c : Circle := ⟨u, by change u ∈ Metric.sphere 0 1; simpa using hu⟩
  let φ := Circle.angleDiff c 1
  have hφ₀ : 0 ≤ φ := Circle.angleDiff_nonneg _ _
  have hφ₁ : φ ≤ 2 * Real.pi := (Circle.angleDiff_lt_two_pi _ _).le
  have htarget : phase φ * u = 1 := by
    exact congrArg (fun z : Circle => (z : ℂ)) (Circle.exp_angleDiff_mul (x := c) (y := 1))
  let n := Nat.ceil (φ / θ)
  have hn₀ : φ ≤ (n : ℝ) * θ := (div_le_iff₀ hθ).mp (Nat.le_ceil (φ / θ))
  have hn₁ : (n : ℝ) * θ < φ + θ := by
    have hh := (mul_lt_mul_iff_of_pos_right hθ).2 (Nat.ceil_lt_add_one (div_nonneg hφ₀ hθ.le))
    simpa [add_mul, hθ.ne'] using hh
  refine ⟨n, by linarith, ?_⟩
  have heq : phase θ ^ n * u = phase ((n : ℝ) * θ - φ) := by
    rw [phase_pow]
    calc
      phase ((n : ℝ) * θ) * u =
          (phase ((n : ℝ) * θ - φ) * phase φ) * u := by rw [← phase_add, sub_add_cancel]
      _ = phase ((n : ℝ) * θ - φ) := by rw [mul_assoc, htarget, mul_one]
  rw [heq]
  exact (phase_dist_one _).trans (by rw [abs_of_nonneg (sub_nonneg.mpr hn₀)]; linarith)

lemma signed_phase_cover (θ : ℝ) (hθ : θ ≠ 0) (u : ℂ) (hu : ‖u‖ = 1) :
    ∃ n : ℕ, (n : ℝ) * |θ| ≤ 2 * Real.pi + |θ| ∧
      ‖phase θ ^ n * u - 1‖ ≤ |θ| := by
  rcases lt_or_gt_of_ne hθ with hneg | hpos
  · obtain ⟨n, hn, hc⟩ := positive_phase_cover (-θ) (neg_pos.mpr hneg) (star u) (by simpa using hu)
    refine ⟨n, by simpa only [abs_of_neg hneg] using hn, ?_⟩
    rw [abs_of_neg hneg]
    have heq : phase (-θ) ^ n * star u - 1 = star (phase θ ^ n * u - 1) := by
      simp only [star_sub, star_mul, star_pow, phase_star, star_one, mul_comm]
    rw [heq, norm_star] at hc
    exact hc
  · simpa only [abs_of_pos hpos] using positive_phase_cover θ hpos u hu

lemma radial_power_loss (r : ℝ) (hr₀ : 0 ≤ r) (hr₁ : r ≤ 1) (n : ℕ) :
    1 - r ^ n ≤ n * (1 - r) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hpow : r ^ n ≤ 1 := pow_le_one₀ hr₀ hr₁
    rw [pow_succ, Nat.cast_add, Nat.cast_one]
    nlinarith

lemma polar_second_moment (z u : ℂ) (hu : ‖u‖ = 1) (n : ℕ) :
    (z ^ n * u * star (phase z.arg ^ n * u)).re = ‖z‖ ^ n := by
  have hz : z = (‖z‖ : ℂ) * phase z.arg := (Complex.norm_mul_exp_arg_mul_I z).symm
  have hw : ‖phase z.arg ^ n * u‖ = 1 := by simp [norm_pow, phase_norm, hu]
  rw [show z ^ n = (‖z‖ : ℂ) ^ n * phase z.arg ^ n by rw [← mul_pow, ← hz]]
  have heq : ((‖z‖ : ℂ) ^ n * phase z.arg ^ n * u) * star (phase z.arg ^ n * u) =
      ((‖z‖ : ℂ) ^ n) * ((phase z.arg ^ n * u) * star (phase z.arg ^ n * u)) := by ring
  rw [heq]
  change ((‖z‖ : ℂ) ^ n * ((phase z.arg ^ n * u) * (starRingEnd ℂ) (phase z.arg ^ n * u))).re = _
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hw]
  simp [← Complex.ofReal_pow]

/-- An explicit numerical criterion sufficient for the phase certificate. -/
theorem phase_cover_at_one_multiplier (z u : ℂ) (hu : ‖u‖ = 1)
    (hz : ‖z‖ ≤ 1) (harg : z.arg ≠ 0) (δ : ℝ) (_hδ : 0 < δ)
    (hsmall : |z.arg| ≤ δ)
    (hloss : (2 * Real.pi + |z.arg|) * (1 - ‖z‖) < |z.arg| * δ ^ 2 / 8) :
    ∃ (n : ℕ) (w : ℂ), ‖w‖ = 1 ∧ ‖w - 1‖ ≤ δ ∧
      2 - 2 * (z ^ n * u * star w).re < δ ^ 2 / 4 := by
  obtain ⟨n, hn, hc⟩ := signed_phase_cover z.arg harg u hu
  refine ⟨n, phase z.arg ^ n * u, by simp [norm_pow, phase_norm, hu], hc.trans hsmall, ?_⟩
  rw [polar_second_moment z u hu n]
  have hrad := radial_power_loss ‖z‖ (norm_nonneg z) hz n
  have hbound := mul_le_mul_of_nonneg_right hn (sub_nonneg.mpr hz)
  have hpos : 0 < |z.arg| := abs_pos.mpr harg
  nlinarith

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053PhaseCover.lean -/

/- BEGIN SOURCE: modules/Mo25053LocalSweep.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

lemma norm_one_sub_le_radial_add_arg (z : ℂ) (hz : ‖z‖ ≤ 1) :
    ‖1 - z‖ ≤ (1 - ‖z‖) + |z.arg| := by
  have hpolar : (‖z‖ : ℂ) * phase z.arg = z := Complex.norm_mul_exp_arg_mul_I z
  have heq : 1 - z = (1 - phase z.arg) + ((1 - ‖z‖ : ℝ) : ℂ) * phase z.arg := by
    calc
      1 - z = 1 - (‖z‖ : ℂ) * phase z.arg := congrArg (fun w : ℂ => 1 - w) hpolar.symm
      _ = _ := by push_cast; ring
  rw [heq]
  calc
    _ ≤ ‖1 - phase z.arg‖ + ‖((1 - ‖z‖ : ℝ) : ℂ) * phase z.arg‖ := norm_add_le _ _
    _ = ‖phase z.arg - 1‖ + (1 - ‖z‖) := by
      rw [norm_sub_rev, norm_mul, phase_norm, mul_one, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hz)]
    _ ≤ (1 - ‖z‖) + |z.arg| := by linarith [phase_dist_one z.arg]

/-- The LOCAL spectral hypothesis supplies a phase with small angle and sufficiently
small radial loss. In particular, convergence of z to 1 is used explicitly. -/
theorem local_spectral_numerical_choice (z : ℕ → ℂ)
    (hz : ∀ j, ‖z j‖ < 1) (h : LocalSpectralBlowup z) (δ : ℝ) (hδ : 0 < δ) :
    ∃ j : ℕ, (z j).arg ≠ 0 ∧ |(z j).arg| ≤ δ ∧
      (2 * Real.pi + |(z j).arg|) * (1 - ‖z j‖) < |(z j).arg| * δ ^ 2 / 8 := by
  have ha : Tendsto (fun j => |(z j).arg|) atTop (𝓝 0) := by
    simpa only [Complex.arg_one, abs_zero, Function.comp_def] using
      ((Complex.continuousAt_arg Complex.one_mem_slitPlane).tendsto.comp h.1).abs
  have hsmall := ha.eventually_lt_const (lt_min hδ zero_lt_one)
  have hbig := h.2.eventually_gt_atTop (1 + 8 * (2 * Real.pi + 1) / δ ^ 2)
  obtain ⟨j, hj, hjbig⟩ := (hsmall.and hbig).exists
  have hdef : 0 < 1 - ‖z j‖ := sub_pos.mpr (hz j)
  have hpolar := norm_one_sub_le_radial_add_arg (z j) (hz j).le
  have hdiv : (1 + 8 * (2 * Real.pi + 1) / δ ^ 2) * (1 - ‖z j‖) < ‖1 - z j‖ :=
    (lt_div_iff₀ hdef).mp hjbig
  have hsq : 0 < δ ^ 2 := sq_pos_of_pos hδ
  have hineq : 8 * (2 * Real.pi + 1) * (1 - ‖z j‖) < |(z j).arg| * δ ^ 2 := by
    have hmul := mul_lt_mul_of_pos_right hdiv hsq
    have hcancel : (1 + 8 * (2 * Real.pi + 1) / δ ^ 2) * (1 - ‖z j‖) * δ ^ 2 =
        (1 - ‖z j‖) * δ ^ 2 + 8 * (2 * Real.pi + 1) * (1 - ‖z j‖) := by
      field_simp
    rw [hcancel] at hmul
    nlinarith
  have harg : (z j).arg ≠ 0 := by
    intro he
    rw [he, abs_zero, zero_mul] at hineq
    have : 0 < 8 * (2 * Real.pi + 1) * (1 - ‖z j‖) := by positivity
    linarith
  refine ⟨j, harg, (lt_min_iff.mp hj).1.le, ?_⟩
  have hangle := (lt_min_iff.mp hj).2
  have hcomp := mul_le_mul_of_nonneg_right (by linarith : 2 * Real.pi + |(z j).arg| ≤ 2 * Real.pi + 1) hdef.le
  linarith

/-- CL 3.1's two-point consequence, proved here from the local spectral condition:
a finite phase cover with enough radial concentration. -/
theorem phaseCertificate_of_local (a b : X) (hd : addOrderOf (a - b) = 0)
    (hlocal : TwoPointLocalCondition a b) : PhaseCoverCertificate a b := by
  obtain ⟨k, hk, h⟩ := hlocal
  intro δ hδ
  have hz (j : ℕ) : ‖twoPointMultiplier a b (k j)‖ < 1 := multiplier_strict a b hd (k j) (hk j)
  obtain ⟨j, harg, hsmall, hloss⟩ := local_spectral_numerical_choice _ hz h δ hδ
  refine ⟨k j, hk j, fun x => ?_⟩
  exact phase_cover_at_one_multiplier _ (chi (k j) x) (chi_norm _ _) (hz j).le harg δ hδ hsmall hloss

/-- A genuine fixed-set obstruction under the stated local spectral hypothesis.
No external literature theorem or sweeping-out axiom is used. -/
theorem fixed_indicator_of_local (a b : X) (hd : addOrderOf (a - b) = 0)
    (hlocal : TwoPointLocalCondition a b) :
    ∃ B : Set X, MeasurableSet B ∧
      (∀ p : ℕ, MemLp (B.indicator (fun _ => (1 : ℝ))) p volume) ∧
      ¬ (∀ᵐ x ∂volume, ∃ L : ℝ, Tendsto
        (fun n : ℕ => (T a b)^[n] (B.indicator (fun _ => (1 : ℝ))) x) atTop (𝓝 L)) :=
  smallSetCover_counterexample a b
    (smallSetCover_of_phaseCertificate a b (phaseCertificate_of_local a b hd hlocal))

/-- The only remaining input to the classification is geometric frequency existence. -/
theorem obstruction_of_tangentFrequencyExistence (hgeom : TangentFrequencyExistence) :
    InfiniteInfiniteObstruction := by
  intro p _ a b hd hs
  obtain ⟨k, t, v, C, hk, ht, ht0, hv, hfirst, hrad⟩ := hgeom a b hd hs
  have hlocal := twoPoint_local_of_tangent a b hd k hk t v C ht ht0 hv hfirst hrad
  obtain ⟨B, _, hLp, hbad⟩ := fixed_indicator_of_local a b hd hlocal
  exact ⟨B.indicator (fun _ => (1 : ℝ)), hLp p, hbad⟩

theorem classification_of_tangentFrequencyExistence (hgeom : TangentFrequencyExistence) :
    CorrectedStatement :=
  classification_of_obstruction (obstruction_of_tangentFrequencyExistence hgeom)

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053LocalSweep.lean -/

/- BEGIN SOURCE: modules/Mo25053ClosedSubgroupLine.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- Elementary replacement for one use of the closed-subgroup Lie theorem:
a limiting direction of arbitrarily small subgroup elements generates a real line.
The existence of that small sequence and of the required direction is not asserted here. -/
theorem line_mem_of_normalized_limit (G : AddSubgroup (ℝ × ℝ))
    (hG : IsClosed (G : Set (ℝ × ℝ))) (u : ℕ → ℝ × ℝ) (v : ℝ × ℝ)
    (hu : ∀ j, u j ∈ G) (hne : ∀ j, u j ≠ 0)
    (hzero : Tendsto u atTop (𝓝 0))
    (hdir : Tendsto (fun j => (‖u j‖⁻¹ : ℝ) • u j) atTop (𝓝 v)) :
    ∀ r : ℝ, r • v ∈ G := by
  intro r
  have hnorm : Tendsto (fun j => ‖u j‖) atTop (𝓝 0) := by simpa using hzero.norm
  have hpos (j : ℕ) : 0 < ‖u j‖ := norm_pos_iff.mpr (hne j)
  let m := fun j => round (r / ‖u j‖)
  have herror (j : ℕ) : |(m j : ℝ) * ‖u j‖ - r| ≤ ‖u j‖ / 2 := by
    have hr := abs_sub_round (r / ‖u j‖)
    have hh := mul_le_mul_of_nonneg_right hr (norm_nonneg (u j))
    have heq : |(m j : ℝ) * ‖u j‖ - r| = |r / ‖u j‖ - (m j : ℝ)| * ‖u j‖ := by
      nth_rw 1 [abs_sub_comm]
      rw [← abs_of_pos (hpos j), ← abs_mul]
      congr 1
      rw [abs_of_pos (hpos j)]
      field_simp [(hpos j).ne']
    rw [heq]
    linarith
  have hcoef : Tendsto (fun j => (m j : ℝ) * ‖u j‖) atTop (𝓝 r) := by
    apply tendsto_iff_norm_sub_tendsto_zero.2
    exact squeeze_zero (fun j => norm_nonneg _)
      (fun j => by simpa only [Real.norm_eq_abs] using herror j)
      (by simpa using hnorm.div_const 2)
  have hlimit := hcoef.smul hdir
  have heq (j : ℕ) : ((m j : ℝ) * ‖u j‖) • ((‖u j‖⁻¹ : ℝ) • u j) = m j • u j := by
    rw [smul_smul, mul_assoc, mul_inv_cancel₀ (hpos j).ne', mul_one]
    exact Int.cast_smul_eq_zsmul ℝ (m j) (u j)
  apply hG.mem_of_tendsto (hlimit.congr (fun j => heq j))
  exact Eventually.of_forall (fun j => G.zsmul_mem (hu j) (m j))


/-- If the closed lifted group contains the horizontal line and an irrational
vertical displacement, it contains the vertical line as well. -/
theorem vertical_line_of_horizontal (G : AddSubgroup (ℝ × ℝ))
    (hG : IsClosed (G : Set (ℝ × ℝ))) (α β : ℝ)
    (hgenerator : (α, β) ∈ G) (hperiod : (0, 1) ∈ G) (hβ : Irrational β)
    (hhorizontal : ∀ r : ℝ, (r, 0) ∈ G) :
    ∀ r : ℝ, (0, r) ∈ G := by
  let V : AddSubgroup ℝ :=
    { carrier := {r | (0, r) ∈ G}
      zero_mem' := G.zero_mem
      add_mem' := by
        intro r s hr hs
        simpa using G.add_mem hr hs
      neg_mem' := by
        intro r hr
        simpa using G.neg_mem hr }
  have hVc : IsClosed (V : Set ℝ) :=
    hG.preimage (continuous_const.prodMk continuous_id)
  have hvβ : β ∈ V := by
    have hh := G.sub_mem hgenerator (hhorizontal α)
    change (0, β) ∈ G
    simpa using hh
  have hv1 : (1 : ℝ) ∈ V := hperiod
  have hincl : AddSubgroup.closure ({β, 1} : Set ℝ) ≤ V := by
    rw [AddSubgroup.closure_le]
    exact Set.pair_subset_iff.mpr ⟨hvβ, hv1⟩
  have hdense : Dense (V : Set ℝ) :=
    ((dense_addSubgroupClosure_pair_iff.mpr (by simpa using hβ)).mono hincl)
  intro r
  have hr := hdense r
  rw [hVc.closure_eq] at hr
  exact hr

/-- A nonzero limiting direction in the lifted subgroup either already has nonzero
second coordinate, or its horizontal line forces a vertical line by irrationality. -/
theorem nonhorizontal_line_of_normalized_limit (G : AddSubgroup (ℝ × ℝ))
    (hG : IsClosed (G : Set (ℝ × ℝ))) (α β : ℝ)
    (hgenerator : (α, β) ∈ G) (hperiod : (0, 1) ∈ G) (hβ : Irrational β)
    (u : ℕ → ℝ × ℝ) (v : ℝ × ℝ) (hv : v ≠ 0)
    (hu : ∀ j, u j ∈ G) (hne : ∀ j, u j ≠ 0)
    (hzero : Tendsto u atTop (𝓝 0))
    (hdir : Tendsto (fun j => (‖u j‖⁻¹ : ℝ) • u j) atTop (𝓝 v)) :
    ∃ w : ℝ × ℝ, w.2 ≠ 0 ∧ ∀ r : ℝ, r • w ∈ G := by
  have hline := line_mem_of_normalized_limit G hG u v hu hne hzero hdir
  by_cases hv₂ : v.2 = 0
  · have hv₁ : v.1 ≠ 0 := by
      intro h
      apply hv
      exact Prod.ext h hv₂
    have hhorizontal (r : ℝ) : (r, 0) ∈ G := by
      have hh := hline (r / v.1)
      have heq : (r / v.1) • v = (r, 0) := by
        ext <;> simp [hv₂, div_mul_cancel₀ _ hv₁]
      rwa [heq] at hh
    have hvertical := vertical_line_of_horizontal G hG α β hgenerator hperiod hβ hhorizontal
    refine ⟨(0, 1), one_ne_zero, fun r => ?_⟩
    simpa using hvertical r
  · exact ⟨v, hv₂, hline⟩

end OMA.S_mo_25053.Formalization

/- END SOURCE: modules/Mo25053ClosedSubgroupLine.lean -/

/- BEGIN SOURCE: modules/Mo25053Remaining.lean -/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- Geometric frequency input, recorded as a proposition value.
The theorem remainingLocalFrequencyExistence in Mo25053Frequency proves it. -/
def RemainingLocalFrequencyExistence : Prop :=
  ∀ a b : X, addOrderOf (a - b) = 0 →
    (∀ n : ℕ, 0 < n → n • (a + b) ≠ 0) →
    ∃ k : ℕ → ℕ, (∀ j, k j ≠ 0) ∧
      Tendsto (fun j => twoPointMultiplier a b (k j)) atTop (𝓝 1) ∧
      Tendsto (fun j => ‖1 - twoPointMultiplier a b (k j)‖ /
        (1 - ‖twoPointMultiplier a b (k j)‖)) atTop atTop

/-- The geometric input is explicit, and is the only unproved input here. -/
theorem obstruction_of_localFrequencyExistence (hgeom : RemainingLocalFrequencyExistence) :
    InfiniteInfiniteObstruction := by
  intro p _ a b hd hs
  obtain ⟨k, hk, hlimit, hratio⟩ := hgeom a b hd hs
  obtain ⟨B, _, hLp, hbad⟩ := fixed_indicator_of_local a b hd ⟨k, hk, hlimit, hratio⟩
  exact ⟨B.indicator (fun _ => (1 : ℝ)), hLp p, hbad⟩

/-- Conditional classification, NOT a proof of the original `main` without hgeom. -/
theorem classification_of_localFrequencyExistence (hgeom : RemainingLocalFrequencyExistence) :
    CorrectedStatement :=
  classification_of_obstruction (obstruction_of_localFrequencyExistence hgeom)

/-- The earlier tangent-frequency route is sufficient for the remaining input. -/
theorem remaining_of_tangentFrequencyExistence (hgeom : TangentFrequencyExistence) :
    RemainingLocalFrequencyExistence := by
  intro a b hd hs
  obtain ⟨k, t, v, C, hk, ht, ht0, hv, hfirst, hrad⟩ := hgeom a b hd hs
  exact twoPoint_local_of_tangent a b hd k hk t v C ht ht0 hv hfirst hrad

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Remaining.lean -/

/- BEGIN SOURCE: modules/Mo25053LiftedLine.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

lemma fract_nat_mul_injective (β : ℝ) (hβ : Irrational β) :
    Function.Injective (fun n : ℕ => Int.fract ((n : ℝ) * β)) := by
  intro i j hij
  by_contra hne
  have hm : (i : ℤ) - j ≠ 0 := by omega
  have hir := hβ.intCast_mul hm
  apply hir.ne_int (⌊(i : ℝ) * β⌋ - ⌊(j : ℝ) * β⌋)
  simp only [Int.fract] at hij
  push_cast
  nlinarith

/-- The lifted subgroup has small nonzero elements: fractional parts give a bounded
injective sequence, and differences along a convergent subsequence tend to zero. -/
theorem lifted_small_sequence (G : AddSubgroup (ℝ × ℝ)) (α β : ℝ)
    (hgen : (α, β) ∈ G) (he₁ : (1, 0) ∈ G) (he₂ : (0, 1) ∈ G)
    (hβ : Irrational β) :
    ∃ u : ℕ → ℝ × ℝ, (∀ j, u j ∈ G) ∧ (∀ j, u j ≠ 0) ∧
      Tendsto u atTop (𝓝 0) := by
  let v := fun n : ℕ => (Int.fract ((n : ℝ) * α), Int.fract ((n : ℝ) * β))
  have hvG (n : ℕ) : v n ∈ G := by
    have h := G.sub_mem (G.sub_mem (G.nsmul_mem hgen n)
      (G.zsmul_mem he₁ ⌊(n : ℝ) * α⌋)) (G.zsmul_mem he₂ ⌊(n : ℝ) * β⌋)
    simp only [Prod.smul_mk, Prod.mk_sub_mk] at h
    simpa only [v, Int.fract, nsmul_eq_mul, zsmul_eq_mul, mul_one, mul_zero, sub_zero] using h
  have hvinj : Function.Injective v := by
    intro i j h
    exact fract_nat_mul_injective β hβ (congrArg Prod.snd h)
  have hvbound (n : ℕ) : v n ∈ Metric.closedBall (0 : ℝ × ℝ) 1 := by
    rw [Metric.mem_closedBall, dist_zero_right, Prod.norm_def, max_le_iff]
    dsimp only [v]
    rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (Int.fract_nonneg _), abs_of_nonneg (Int.fract_nonneg _)]
    exact ⟨(Int.fract_lt_one _).le, (Int.fract_lt_one _).le⟩
  obtain ⟨c, _, φ, hφ, hlim⟩ := (isCompact_closedBall (0 : ℝ × ℝ) 1).tendsto_subseq hvbound
  let u := fun n => v (φ (n + 1)) - v (φ n)
  refine ⟨u, fun n => G.sub_mem (hvG _) (hvG _), ?_, ?_⟩
  · intro n he
    have hh := hvinj (sub_eq_zero.mp he)
    exact (hφ (Nat.lt_succ_self n)).ne' hh
  · have hs := hlim.comp (tendsto_add_atTop_nat 1)
    simpa only [Function.comp_def, sub_self] using hs.sub hlim

/-- Compactness of the unit sphere provides a nonzero normalized limiting direction. -/
theorem normalized_subsequence (u : ℕ → ℝ × ℝ) (hne : ∀ j, u j ≠ 0) :
    ∃ (v : ℝ × ℝ) (φ : ℕ → ℕ), v ≠ 0 ∧ StrictMono φ ∧
      Tendsto (fun j => (‖u (φ j)‖⁻¹ : ℝ) • u (φ j)) atTop (𝓝 v) := by
  let w := fun j => (‖u j‖⁻¹ : ℝ) • u j
  have hw (j : ℕ) : ‖w j‖ = 1 := by
    simp [w, norm_smul, norm_ne_zero_iff.mpr (hne j)]
  have hb (j : ℕ) : w j ∈ Metric.closedBall (0 : ℝ × ℝ) 1 := by
    simpa only [Metric.mem_closedBall, dist_zero_right, hw] using (le_refl (1 : ℝ))
  obtain ⟨v, _, φ, hφ, hlim⟩ := (isCompact_closedBall (0 : ℝ × ℝ) 1).tendsto_subseq hb
  have hvnorm : ‖v‖ = 1 := by
    have hh := hlim.norm
    simp only [Function.comp_apply, hw] at hh
    exact tendsto_nhds_unique hh tendsto_const_nhds
  refine ⟨v, φ, ?_, hφ, hlim⟩
  intro h
  simp [h] at hvnorm

/-- Complete elementary geometric line theorem for the lifted two-dimensional group. -/
theorem lifted_nonhorizontal_line (G : AddSubgroup (ℝ × ℝ))
    (hG : IsClosed (G : Set (ℝ × ℝ))) (α β : ℝ)
    (hgen : (α, β) ∈ G) (he₁ : (1, 0) ∈ G) (he₂ : (0, 1) ∈ G)
    (hβ : Irrational β) :
    ∃ w : ℝ × ℝ, w.2 ≠ 0 ∧ ∀ r : ℝ, r • w ∈ G := by
  obtain ⟨u, hu, hne, hzero⟩ := lifted_small_sequence G α β hgen he₁ he₂ hβ
  obtain ⟨v, φ, hv, hφ, hdir⟩ := normalized_subsequence u hne
  exact nonhorizontal_line_of_normalized_limit G hG α β hgen he₂ hβ
    (u ∘ φ) v hv (fun j => hu (φ j)) (fun j => hne (φ j))
    (hzero.comp hφ.tendsto_atTop) hdir

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053LiftedLine.lean -/

/- BEGIN SOURCE: modules/Mo25053TorusLine.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

noncomputable def torusProjection : (ℝ × ℝ) →+ (X × X) where
  toFun x := ((x.1 : X), (x.2 : X))
  map_zero' := rfl
  map_add' _ _ := rfl

lemma torusProjection_continuous : Continuous torusProjection :=
  ((AddCircle.continuous_mk' (1 : ℝ)).comp continuous_fst).prodMk
    ((AddCircle.continuous_mk' (1 : ℝ)).comp continuous_snd)

/-- The closed cyclic subgroup generated by (d,s), with s of infinite order,
contains the projected image of a real line whose second coordinate is nonzero. -/
theorem torus_nonhorizontal_line (d s : X) (hs : addOrderOf s = 0) :
    ∃ w : ℝ × ℝ, w.2 ≠ 0 ∧ ∀ r : ℝ,
      torusProjection (r • w) ∈ closure (Set.range (fun n : ℤ => n • (d, s))) := by
  obtain ⟨α, hα⟩ := QuotientAddGroup.mk_surjective d
  obtain ⟨β, hβ⟩ := QuotientAddGroup.mk_surjective s
  have hβirr : Irrational β := by
    have hh := AddCircle.denseRange_zsmul_iff.mpr hs
    rw [← hβ] at hh
    simpa only [div_one] using AddCircle.denseRange_zsmul_coe_iff.mp hh
  let H := (AddSubgroup.zmultiples (d, s)).topologicalClosure
  have hH : IsClosed (H : Set (X × X)) := AddSubgroup.isClosed_topologicalClosure _
  have hHcoe : (H : Set (X × X)) = closure (Set.range (fun n : ℤ => n • (d, s))) := by
    simp only [H, AddSubgroup.topologicalClosure_coe, AddSubgroup.coe_zmultiples]
  let G := H.comap torusProjection
  have hG : IsClosed (G : Set (ℝ × ℝ)) := hH.preimage torusProjection_continuous
  have hgen : (α, β) ∈ G := by
    change torusProjection (α, β) ∈ H
    have hp : torusProjection (α, β) = (d, s) := Prod.ext hα hβ
    rw [hp]
    apply (AddSubgroup.zmultiples (d, s)).le_topologicalClosure
    exact ⟨1, by simp⟩
  have he₁ : (1, 0) ∈ G := by
    change (((1 : ℝ) : X), ((0 : ℝ) : X)) ∈ H
    simp only [AddCircle.coe_period, AddCircle.coe_zero]
    exact H.zero_mem
  have he₂ : (0, 1) ∈ G := by
    change (((0 : ℝ) : X), ((1 : ℝ) : X)) ∈ H
    simp only [AddCircle.coe_period, AddCircle.coe_zero]
    exact H.zero_mem
  obtain ⟨w, hw, hline⟩ := lifted_nonhorizontal_line G hG α β hgen he₁ he₂ hβirr
  refine ⟨w, hw, fun r => ?_⟩
  rw [← hHcoe]
  exact hline r

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053TorusLine.lean -/

/- BEGIN SOURCE: modules/Mo25053PathEstimates.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

lemma phase_dist (s t : ℝ) : ‖phase s - phase t‖ ≤ |s - t| := by
  have heq : phase s - phase t = (phase (s - t) - 1) * phase t := by
    rw [sub_mul, ← phase_add, sub_add_cancel, one_mul]
  rw [heq, norm_mul, phase_norm, mul_one]
  exact phase_dist_one _

lemma average_unit_radial_defect (u v : ℂ) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    1 - ‖(u + v) / 2‖ ≤ ‖u - v‖ ^ 2 / 4 := by
  have hn : ‖((u + v) / 2) * star v‖ = ‖(u + v) / 2‖ := by simp [hv]
  have hre := Complex.re_le_norm (((u + v) / 2) * star v)
  rw [hn] at hre
  have hsq := unit_distance_sq u v hu hv
  have hre' : (((u + v) / 2) * star v).re = ((u * star v).re + 1) / 2 := by
    have hvv : v * star v = 1 := by
      change v * (starRingEnd ℂ) v = 1
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hv]
      norm_num
    rw [add_div, add_mul, div_mul_eq_mul_div, div_mul_eq_mul_div, hvv]
    simp
    ring
  rw [hre'] at hre
  linarith

noncomputable def multiplierPath (w : ℝ × ℝ) (t : ℝ) : ℂ :=
  (phase ((2 * Real.pi * (w.2 + w.1)) * t) +
   phase ((2 * Real.pi * (w.2 - w.1)) * t)) / 2

lemma multiplierPath_zero (w : ℝ × ℝ) : multiplierPath w 0 = 1 := by
  simp [multiplierPath, phase]

lemma phase_linear_hasDerivAt (c : ℝ) :
    HasDerivAt (fun t : ℝ => phase (c * t)) ((c : ℂ) * Complex.I) 0 := by
  simpa [phase] using (((hasDerivAt_id (0 : ℝ)).const_mul c).ofReal_comp.mul_const Complex.I).cexp

lemma multiplierPath_hasDerivAt (w : ℝ × ℝ) :
    HasDerivAt (multiplierPath w) ((2 * Real.pi * w.2 : ℝ) * Complex.I) 0 := by
  have h := ((phase_linear_hasDerivAt (2 * Real.pi * (w.2 + w.1))).add
    (phase_linear_hasDerivAt (2 * Real.pi * (w.2 - w.1)))).div_const (2 : ℂ)
  have heq : (((2 * Real.pi * (w.2 + w.1) : ℝ) : ℂ) * Complex.I +
      ((2 * Real.pi * (w.2 - w.1) : ℝ) : ℂ) * Complex.I) / 2 =
      ((2 * Real.pi * w.2 : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  rw [heq] at h
  exact h

lemma multiplierPath_radial (w : ℝ × ℝ) (t : ℝ) :
    1 - ‖multiplierPath w t‖ ≤ (4 * Real.pi * w.1) ^ 2 / 4 * t ^ 2 := by
  let s := (2 * Real.pi * (w.2 + w.1)) * t
  let r := (2 * Real.pi * (w.2 - w.1)) * t
  have hrad := average_unit_radial_defect (phase s) (phase r) (phase_norm s) (phase_norm r)
  have hdiff := phase_dist s r
  have hsq : ‖phase s - phase r‖ ^ 2 ≤ |s - r| ^ 2 :=
    (sq_le_sq₀ (norm_nonneg _) (abs_nonneg _)).2 hdiff
  have heq : |s - r| ^ 2 / 4 = (4 * Real.pi * w.1) ^ 2 / 4 * t ^ 2 := by
    rw [sq_abs]
    dsimp [s, r]
    ring
  exact hrad.trans ((div_le_div_of_nonneg_right hsq (by norm_num)).trans_eq heq)

/-- Open inequalities, rather than a quotient at a unit-modulus path point, will
be transferred from the real line to actual integer frequencies. -/
theorem multiplierPath_open_test (w : ℝ × ℝ) (hw : w.2 ≠ 0)
    (M ε : ℝ) (hM : 0 ≤ M) (hε : 0 < ε) :
    ∃ t : ℝ, 0 < t ∧ ‖1 - multiplierPath w t‖ < ε ∧
      M * (1 - ‖multiplierPath w t‖) < ‖1 - multiplierPath w t‖ := by
  let t := fun j : ℕ => (1 : ℝ) / (j + 1)
  have ht (j : ℕ) : 0 < t j := by dsimp [t]; positivity
  have ht0 : Tendsto t atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have htR : Tendsto t atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht0, Eventually.of_forall ht⟩
  let D : ℂ := (2 * Real.pi * w.2 : ℝ) * Complex.I
  have hD : D ≠ 0 := by
    dsimp [D]
    exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (mul_ne_zero (mul_ne_zero (by norm_num) Real.pi_ne_zero) hw)) Complex.I_ne_zero
  have hslope := (multiplierPath_hasDerivAt w).tendsto_slope_zero_right.comp htR
  have hnorm : Tendsto (fun j => ‖1 - multiplierPath w (t j)‖ / t j) atTop (𝓝 ‖D‖) := by
    have hh := hslope.norm
    simp only [Function.comp_def, zero_add, multiplierPath_zero, norm_smul, Real.norm_eq_abs,
      abs_inv, abs_of_pos (ht _), norm_sub_rev] at hh
    simpa only [D, div_eq_mul_inv, mul_comm] using hh
  have hcont := (multiplierPath_hasDerivAt w).continuousAt.tendsto.comp ht0
  have hnear : Tendsto (fun j => ‖1 - multiplierPath w (t j)‖) atTop (𝓝 0) := by
    simpa only [Function.comp_def, multiplierPath_zero, sub_self, norm_zero] using (hcont.const_sub (1 : ℂ)).norm
  let C := (4 * Real.pi * w.1) ^ 2 / 4
  have hsmall : Tendsto (fun j => M * C * t j) atTop (𝓝 0) := by simpa using ht0.const_mul (M * C)
  have hb₁ := hnorm.eventually_const_lt (show ‖D‖ / 2 < ‖D‖ by linarith [norm_pos_iff.mpr hD])
  have hb₂ := hsmall.eventually_lt_const (show (0 : ℝ) < ‖D‖ / 2 by positivity)
  have hb₃ := hnear.eventually_lt_const hε
  obtain ⟨j, hj₁, hj₂, hj₃⟩ := (hb₁.and (hb₂.and hb₃)).exists
  refine ⟨t j, ht j, hj₃, ?_⟩
  have hratio : M * C * t j < ‖1 - multiplierPath w (t j)‖ / t j := hj₂.trans hj₁
  have hmul := (lt_div_iff₀ (ht j)).mp hratio
  have hrad := mul_le_mul_of_nonneg_left (multiplierPath_radial w (t j)) hM
  dsimp only [C] at hmul
  nlinarith

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053PathEstimates.lean -/

/- BEGIN SOURCE: modules/Mo25053FrequencySelection.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

noncomputable def torusMultiplier (p : X × X) : ℂ :=
  (chi 1 (p.2 + p.1) + chi 1 (p.2 - p.1)) / 2

lemma torusMultiplier_continuous : Continuous torusMultiplier :=
  (((chi_continuous 1).comp (continuous_snd.add continuous_fst)).add
    ((chi_continuous 1).comp (continuous_snd.sub continuous_fst))).div_const 2

lemma chi_one_coe (r : ℝ) : chi 1 (r : X) = phase (2 * Real.pi * r) := by
  simp only [chi, one_nsmul, AddCircle.toCircle_apply_mk, Circle.coe_exp, div_one, phase]

lemma torusMultiplier_on_line (w : ℝ × ℝ) (t : ℝ) :
    torusMultiplier (torusProjection (t • w)) = multiplierPath w t := by
  change (chi 1 (((t * w.2 : ℝ) : X) + ((t * w.1 : ℝ) : X)) +
    chi 1 (((t * w.2 : ℝ) : X) - ((t * w.1 : ℝ) : X))) / 2 = _
  rw [← AddCircle.coe_add, ← AddCircle.coe_sub, chi_one_coe, chi_one_coe]
  rw [show 2 * Real.pi * (t * w.2 + t * w.1) = (2 * Real.pi * (w.2 + w.1)) * t by ring,
    show 2 * Real.pi * (t * w.2 - t * w.1) = (2 * Real.pi * (w.2 - w.1)) * t by ring]
  rfl

lemma torusMultiplier_nat (a b : X) (n : ℕ) :
    torusMultiplier (n • (a - b, a + b)) = twoPointMultiplier a b (2 * n) := by
  have ha : n • (a + b) + n • (a - b) = (2 * n) • a := by
    simp only [nsmul_add, nsmul_sub, mul_nsmul, two_nsmul]
    abel
  have hb : n • (a + b) - n • (a - b) = (2 * n) • b := by
    simp only [nsmul_add, nsmul_sub, mul_nsmul, two_nsmul]
    abel
  change (chi 1 (n • (a + b) + n • (a - b)) + chi 1 (n • (a + b) - n • (a - b))) / 2 = _
  rw [ha, hb]
  simp only [twoPointMultiplier, chi, one_nsmul]

lemma chi_neg (k : ℕ) (x : X) : chi k (-x) = star (chi k x) := by
  simp only [chi, smul_neg, AddCircle.toCircle_neg, Circle.coe_inv_eq_conj]
  rfl

lemma torusMultiplier_neg (p : X × X) : torusMultiplier (-p) = star (torusMultiplier p) := by
  have ha : (-p).2 + (-p).1 = -(p.2 + p.1) := by change -p.2 + -p.1 = _; abel
  have hb : (-p).2 - (-p).1 = -(p.2 - p.1) := by change -p.2 - -p.1 = _; abel
  simp only [torusMultiplier, ha, hb, chi_neg, star_div₀, star_add, star_ofNat]

lemma torusMultiplier_integer_norms (a b : X) (n : ℤ) :
    ‖torusMultiplier (n • (a - b, a + b))‖ = ‖twoPointMultiplier a b (2 * n.natAbs)‖ ∧
    ‖1 - torusMultiplier (n • (a - b, a + b))‖ = ‖1 - twoPointMultiplier a b (2 * n.natAbs)‖ := by
  cases n with
  | ofNat n =>
    change ‖torusMultiplier (n • (a - b, a + b))‖ = ‖twoPointMultiplier a b (2 * n)‖ ∧
      ‖1 - torusMultiplier (n • (a - b, a + b))‖ = ‖1 - twoPointMultiplier a b (2 * n)‖
    rw [torusMultiplier_nat]
    exact ⟨rfl, rfl⟩
  | negSucc n =>
    simp only [negSucc_zsmul, Int.natAbs_negSucc]
    change ‖torusMultiplier (-((n + 1) • (a - b, a + b)))‖ = ‖twoPointMultiplier a b (2 * (n + 1))‖ ∧
      ‖1 - torusMultiplier (-((n + 1) • (a - b, a + b)))‖ = ‖1 - twoPointMultiplier a b (2 * (n + 1))‖
    rw [torusMultiplier_neg, torusMultiplier_nat, norm_star]
    refine ⟨rfl, ?_⟩
    have heq (z : ℂ) : 1 - star z = star (1 - z) := by simp only [star_sub, star_one]
    rw [heq, norm_star]

/-- Actual nonzero natural frequencies satisfying an arbitrary local open test.
The frequency is twice the absolute value of the integer orbit index. -/
theorem exists_frequency_open_test (a b : X) (hs : addOrderOf (a + b) = 0)
    (M ε : ℝ) (hM : 0 ≤ M) (hε : 0 < ε) :
    ∃ k : ℕ, k ≠ 0 ∧ ‖1 - twoPointMultiplier a b k‖ < ε ∧
      M * (1 - ‖twoPointMultiplier a b k‖) < ‖1 - twoPointMultiplier a b k‖ := by
  obtain ⟨w, hw, hline⟩ := torus_nonhorizontal_line (a - b) (a + b) hs
  obtain ⟨t, _, hnear, hratio⟩ := multiplierPath_open_test w hw M ε hM hε
  let U : Set (X × X) := {p | ‖1 - torusMultiplier p‖ < ε ∧
    M * (1 - ‖torusMultiplier p‖) < ‖1 - torusMultiplier p‖}
  have hc := torusMultiplier_continuous
  have hU : IsOpen U :=
    (isOpen_lt (continuous_const.sub hc).norm continuous_const).inter
      (isOpen_lt (continuous_const.mul (continuous_const.sub hc.norm))
        (continuous_const.sub hc).norm)
  have hin : torusProjection (t • w) ∈ U := by
    change _ ∧ _
    rw [torusMultiplier_on_line]
    exact ⟨hnear, hratio⟩
  obtain ⟨p, hp, n, rfl⟩ := mem_closure_iff.mp (hline t) U hU hin
  have hn₁ := (torusMultiplier_integer_norms a b n).1
  have hn₂ := (torusMultiplier_integer_norms a b n).2
  change ‖1 - torusMultiplier _‖ < ε ∧ M * (1 - ‖torusMultiplier _‖) < ‖1 - torusMultiplier _‖ at hp
  rw [hn₁, hn₂] at hp
  refine ⟨2 * n.natAbs, ?_, hp⟩
  intro hk
  have hbad := hp.2
  rw [hk] at hbad
  simp [twoPointMultiplier, chi] at hbad

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053FrequencySelection.lean -/

/- BEGIN SOURCE: modules/Mo25053Frequency.lean -/

open Filter Topology
namespace OMA.S_mo_25053.Formalization

/-- The last geometric input is now proved. The chosen actual frequencies approach
multiplier 1 while their local spectral ratios tend to infinity. -/
theorem remainingLocalFrequencyExistence : RemainingLocalFrequencyExistence := by
  intro a b hd hs
  have hs0 : addOrderOf (a + b) = 0 := by
    by_contra h
    exact hs _ (Nat.pos_of_ne_zero h) (addOrderOf_nsmul_eq_zero (a + b))
  choose k hk hnear hratio using fun j : ℕ =>
    exists_frequency_open_test a b hs0 (j : ℝ) (1 / (j + 1)) (Nat.cast_nonneg j) (by positivity)
  refine ⟨k, hk, ?_, ?_⟩
  · have hnorm : Tendsto (fun j => ‖1 - twoPointMultiplier a b (k j)‖) atTop (𝓝 0) :=
      squeeze_zero (fun _ => norm_nonneg _) (fun j => (hnear j).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    exact tendsto_iff_norm_sub_tendsto_zero.2 (by simpa only [norm_sub_rev] using hnorm)
  · have hbound (j : ℕ) : (j : ℝ) ≤ ‖1 - twoPointMultiplier a b (k j)‖ /
        (1 - ‖twoPointMultiplier a b (k j)‖) := by
      have hpos : 0 < 1 - ‖twoPointMultiplier a b (k j)‖ :=
        sub_pos.mpr (multiplier_strict a b hd (k j) (hk j))
      exact ((lt_div_iff₀ hpos).2 (hratio j)).le
    exact tendsto_atTop_mono hbound tendsto_natCast_atTop_atTop

/-- The double-infinite branch, with no remaining geometric or analytic hypotheses. -/
theorem infiniteInfiniteObstruction : InfiniteInfiniteObstruction :=
  obstruction_of_localFrequencyExistence remainingLocalFrequencyExistence

/-- The original corrected classification, with all branches proved. -/
theorem completeClassification : CorrectedStatement :=
  classification_of_localFrequencyExistence remainingLocalFrequencyExistence

end OMA.S_mo_25053.Formalization
/- END SOURCE: modules/Mo25053Frequency.lean -/

/- BEGIN SOURCE: modules/Mo25053Main.lean -/

/-!
# Complete proof of the unchanged mo-25053 classification

Original problem: https://mathoverflow.net/questions/25053
Proposed corrected statement:
https://github.com/lefttosolve2/open-math-agents/issues/199128#issuecomment-7486432277
Natural-language classification and proof supplied by the user:
https://github.com/lefttosolve2/open-math-agents/issues/199128#issuecomment-7485286533

Lean 4.33.1 / Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
The statement below is copied unchanged from the previously verified proposal.
All proof inputs are supplied by the imported, kernel-checked modules.
-/

open MeasureTheory Filter Topology
namespace OMA.S_mo_25053

/-- Full classification for the original powers, real observables, and every natural p ≥ 1. -/
theorem main :
    ∀ p : ℕ, 1 ≤ p → ∀ a b : AddCircle (1 : ℝ),
      ((∀ f : AddCircle (1 : ℝ) → ℝ, MemLp f p volume →
          (∀ᵐ x ∂volume, ∃ L : ℝ,
            Tendsto (fun n : ℕ => (T a b)^[n] f x) atTop (𝓝 L))) ↔
        ((0 < addOrderOf (a - b) ∧ addOrderOf (a - b) • b = 0) ∨
          (addOrderOf (a - b) = 0 ∧
            ∃ n : ℕ, 0 < n ∧ n • (a + b) = 0))) := by
  exact Formalization.completeClassification

end OMA.S_mo_25053
/- END SOURCE: modules/Mo25053Main.lean -/

#print axioms OMA.S_mo_25053.Formalization.remainingLocalFrequencyExistence
#print axioms OMA.S_mo_25053.Formalization.infiniteInfiniteObstruction
#print axioms OMA.S_mo_25053.main
