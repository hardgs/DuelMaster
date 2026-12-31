-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(811734, "D/D/D Contract Change", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: Activate 1 of these effects; \u{25cf} Banish 1 \"D/D/D\" monster from your Graveyard, and if you do, the attacking monster loses ATK equal to the banished monster's ATK.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 Level 4 or lower \"D/D\" Pendulum Monster from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "d/d" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
