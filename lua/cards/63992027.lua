-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63992027, "Double Cipher", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent controls a monster with the highest ATK on the field (even if tied): Target 1 \"Galaxy-Eyes\" or \"Cipher\" Xyz Monster you control that has Xyz Material; detach all Xyz Materials from that Xyz Monster, and if you do, Special Summon 1 monster from your Extra Deck with the same name as t",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "galaxy-eyes", "cipher" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
