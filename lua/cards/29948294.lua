-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29948294, "Branded in High Spirits", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Reveal 1 monster in your hand and send 1 Level 8 Fusion Monster from your Extra Deck to the GY with the same Type that has 2500 ATK or DEF, then you can apply this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard the revealed monster, and if you do, add 1 \"Fallen of Albaz\", or 1 monst" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fallen of albaz" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During the End Phase, if a Fusion Monster was sent to your GY this turn: You can add this card from the GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
