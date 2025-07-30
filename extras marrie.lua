XML([=[
<triggers>

  <trigger
   enabled="y"
   group="planetary mining"
   ignore_case="y"
   lines_to_match="2"
   match="A recorded voice on a large planetary mining drone whispers, &quot;A pocket of * has been detected.&quot; You set it on the ground and watch as it begins carefully digging."
   multi_line="y"
   name="StartDigging"
   regexp="y"
   sequence="60"
   <send>
   mplay("activity\PlanetaryMining\StartDigging")
  <send/>
</trigger>
  
<trigger
   enabled="y"
   group="planetary mining"
   ignore_case="y"
   match="^An enormous tunnel rat slinks in\.$"
   name="tunnle_rat1"
   regexp="y"
   sequence="60"
   <send>
   mplay("activity\PlanetaryMining\TunnleRat")
  </send>
</trigger>

  <trigger
   enabled="y"
   expand_variables="y"
   group="planetary mining"
   match="^A (.*?) tunnel rat slinks in\.$"
   name="TunnleRat"
   regexp="y"
   sequence="80"
<send>
mplay("miriani\activity\PlanetaryMining\TunnleRat.wav")
  <send/>
  </trigger>

  <trigger
   enabled="y"
   group="planetary mining"
   ignore_case="y"
      match="^A large planetary mining drone beeps quietly, indicating that it has stored one unit of material\.$"
   name="material_stored"
   omit_from_output="y"
   regexp="y"
   send_to="2"
   sequence="100"
<send>
   mplay("activity\PlanetaryMining\SoftBeep")
  >
  <send>
   one unit  of material has been stored
  </send>
  </send>
  </trigger>

</triggers>
]=])