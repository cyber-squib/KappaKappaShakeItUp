if not arg[2] then

  print("112 hz + "..arg[1].." semitones = "..112*math.pow(2,arg[1]/12).. " hz")

else

  print(arg[1].." hz - 112 hz = "..12*math.log(arg[1]/112)/math.log(2).." semitones")

end