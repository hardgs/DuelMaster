-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25518020, "Machine Assembly Line", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Machine-Type monsters on the field gain 200 ATK. Each time a face-up Machine-Type monster(s) on the field is destroyed by battle or card effect, place 2 Junk Counters on this card.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return kit.matches({ race = "Machine", kind = "monster", faceUp = true }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can send this card to the Graveyard, then target 1 Machine-Type monster in your Graveyard whose Level is less than or equal to the number of Junk Counters that were on this card; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
