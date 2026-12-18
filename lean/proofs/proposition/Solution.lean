-- trureturing-ref: 060fac089551160835dd585d40de3b7a4de1c0c2
import Target
import D5.S3.Combinatorics.Lattices.GenkinDyadicPackingAsymptotic

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact GenkinPacking.not_uniform_packing_gain h
