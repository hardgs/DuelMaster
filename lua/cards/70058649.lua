-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70058649, "Clown Crew Soiree Operations", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each of these effects of \"Clown Crew Soiree Operations\" once per turn, also until the end of the next turn after this card resolves, you cannot activate the effects of monsters Special Summoned from the Deck or Extra Deck); \u{25cf} Special Summon up to 2 \"",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Clown Crew\" monster from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "clown crew" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: You can banish this card from your GY; immediately after this effect resolves, Tribute Summon 1 \"Clown Crew\" monster face-up.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "clown crew" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
