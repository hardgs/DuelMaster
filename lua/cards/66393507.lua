-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66393507, "X-Krawler Neurogos", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Krawler\" monsters this card points to cannot be destroyed by battle, gain 300 ATK/DEF, and if they battle your opponent's monster, any battle damage they inflict to your opponent is doubled.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this face-up card is destroyed by battle, or leaves the field because of an opponent's card effect while its owner controls it: You can target 2 \"Krawler\" monsters with different names in your GY; Special Summon them in face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "krawler" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
