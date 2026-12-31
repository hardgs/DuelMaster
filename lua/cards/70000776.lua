-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70000776, "Hidden Temples of Necrovalley", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if both a \"Gravekeeper's\" monster and \"Necrovalley\" are on the field. Neither player can Special Summon monsters, except \"Gravekeeper's\" monsters. If either a \"Gravekeeper's\" monster or \"Necrovalley\" is not on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gravekeeper's" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
