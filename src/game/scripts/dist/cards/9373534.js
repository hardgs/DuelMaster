// GENERATED from 9373534.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(9373534, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a \"Ninja\" monster. It gains 700 ATK.",
    stat: {
      atk: 700,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    mandatory: true,
    description: "When this card is sent from the field to the Graveyard: Inflict 700 damage to your opponent.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.from !== "hand") : $0)) ? (g.event.from !== "deck") : $1)) ? (g.event.from !== "extra") : $2);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 700,
        who: "opponent",
      });
    },
  });
}, { name: "Fuhma Shuriken" });
