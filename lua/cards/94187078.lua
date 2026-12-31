-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94187078, "Drytron Nova", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Drytron\" monster from your Deck, but destroy it during the End Phase. You cannot Special Summon monsters, except monsters that cannot be Normal Summoned/Set, the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "drytron" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
