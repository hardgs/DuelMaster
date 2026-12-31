// GENERATED from 15735108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15735108, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Immediately after this effect resolves, Tribute Summon 1 monster (and you can Tribute monsters your opponent controls even though you do not control them), but it cannot be Tributed this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent from the field to the GY: Your opponent can apply this card's preceding effect.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.from !== "hand") : $0)) ? (g.event.from !== "deck") : $1)) ? (g.event.from !== "extra") : $2);
    },
    operation: (g) => {
    },
  });
}, { name: "Spell Card \"Soul Exchange\"" });
