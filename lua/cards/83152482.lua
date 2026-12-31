-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83152482, "Union Carrier", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up monster you control; equip 1 monster to it from your hand or Deck with its same original Type or Attribute.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "The equipped monster gains 1000 ATK.",
    stat = { atk = 1000 },
  }
end)
