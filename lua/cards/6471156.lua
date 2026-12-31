-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6471156, "Perform Puppet", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Gimmick Puppet\" monster from your GY; all monsters you currently control become that banished monster's Level, until the end of this turn (even if this card leaves the field). If a face-up \"Gimmick Puppet\" monster(s) you control is destroyed by battle or an opponent's card effect a",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "gimmick puppet" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
