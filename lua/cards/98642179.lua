-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98642179, "Ferocious Flame Swordsman", function(c)
  c:continuous{
    range = { "monster" },
    description = "2 monsters with different names\nAll Warrior monsters on the field gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ race = "Warrior", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Link Summoned card is destroyed by battle, or by an opponent's card effect while in its owner's Monster Zone: You can target 1 non-Link Warrior monster in your GY; Special Summon it, but banish it when it leaves the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", kind = "monster", notLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
