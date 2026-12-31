-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12157563, "Forbidden Ritual Art", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Ritual Summon 1 Ritual Monster from your GY by banishing monsters from your GY whose total Levels equal the Level of the Ritual Monster, but destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; once this turn, when you Ritual Summon, you can also use Ritual Monster(s) in your GY as Tribute(s) for the Ritual Summon, by banishing them.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
