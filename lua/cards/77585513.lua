card(77585513, "Jinzo", function(c)
  -- while face-up, Trap Cards cannot be activated (enforced by the engine through the negate_traps flag)
  c:continuous{ range = {"monster"}, props = {"negate_traps"}, description = "Trap Cards cannot be activated." }
end)
