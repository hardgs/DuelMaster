-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72921536, "Animimicat", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Tribute 1 monster (if you control \"Toon World\", you can Tribute 1 monster your opponent controls instead), and if you do, Special Summon 1 monster that mentions \"Toon World\" from your hand or Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "toon world" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "toon world" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
