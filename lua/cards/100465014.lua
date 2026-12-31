-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465014, "Arachno-Cannibalism", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Insect monster from your hand or field; increase the Levels of all Insect monsters you currently control by the Level the Tributed monster had, then you can add 1 Insect monster from your Deck to your hand with the same Level as an Insect monster you control.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY and Tribute 1 Insect monster; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
