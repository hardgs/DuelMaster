-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83032858, "Elementsaber Aina", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Elementsaber\" monster from your hand to the GY, then target 1 \"Elementsaber\" monster (except \"Elementsaber Aina\") or \"Elemental Lord\" monster (that has been properly Summoned) in your GY; Special Summon it, ignoring its Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "elementsaber" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "elementsaber", "elementsaber aina", "elemental lord" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
