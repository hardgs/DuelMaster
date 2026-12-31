-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70703416, "Hexa Spirit of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control another \"Ice Barrier\" monster, monsters your opponent controls lose 500 ATK/DEF.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "ice barrier" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send 1 Level 3 or lower \"Ice Barrier\" monster from your Deck to the GY, and if you do, this card's Level becomes the same as that monster's, until the end of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "ice barrier" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
