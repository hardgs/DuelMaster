-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42469671, "Thunderforce Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card's activation and effect cannot be negated. If you control a monster whose original name is \"Slifer the Sky Dragon\": Destroy as many face-up monsters your opponent controls as possible, then, if you activated this card during your Main Phase, you can apply the following effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
