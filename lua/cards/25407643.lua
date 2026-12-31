-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25407643, "Secret Sanctuary of the Spellcasters", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a monster(s) (except a Spellcaster-Type monster) is Normal or Special Summoned to your opponent's side of the field while you control another face-up Spell Card and your opponent does not control any face-up Spell Cards: That monster cannot attack or activate its effects this turn. (This applie",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
