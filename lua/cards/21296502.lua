-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21296502, "Toon Dark Magician", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Toon\" card, then activate 1 of these effects; \u{25cf} Special Summon 1 Toon monster from your Deck, except \"Toon Dark Magician\", ignoring its Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "toon" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Toon\" Spell/Trap from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "toon" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
