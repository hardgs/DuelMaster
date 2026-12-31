-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8662794, "Codebreaker Zero Day", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Link Monsters pointing to this card lose 1000 ATK, except \"Codebreaker\" Link Monsters.",
    stat = { atk = -1000 },
    appliesTo = function(g, t) return kit.matches({ names = { "codebreaker" }, kind = "monster", isLink = true }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "If a \"Codebreaker\" Link Monster(s) on the field is destroyed by battle or card effect, while this card is on the field: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can add 1 \"Codebreaker Zero Day\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "codebreaker zero day" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
