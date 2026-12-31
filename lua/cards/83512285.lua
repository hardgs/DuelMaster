-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83512285, "Hyper Galaxy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 monster with 2000 or more ATK, except \"Galaxy-Eyes Photon Dragon\", then target 1 monster your opponent controls with 2000 or more ATK; Tribute it, and if you do, Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand, Deck, or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", atkMin = 2000 } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", atkMin = 2000 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
