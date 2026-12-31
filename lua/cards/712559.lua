-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(712559, "Amazoness Village", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Amazoness\" monsters gain 200 ATK.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return kit.matches({ names = { "amazoness" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an \"Amazoness\" monster is destroyed by battle or card effect and sent to the GY: You can Special Summon 1 \"Amazoness\" monster from your Deck with a Level less than or equal to that \"Amazoness\" monster in the GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "amazoness" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
