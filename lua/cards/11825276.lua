-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11825276, "Meizen the Battle Ninja", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect (Quick Effect): You can Special Summon 1 \"Ninja\" monster from your Deck in face-up or face-down Defense Position.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
