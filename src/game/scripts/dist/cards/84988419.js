// GENERATED from 84988419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84988419, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle or card effects, also you take no battle damage from attacks involving this card.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    description: "If this card battles a Special Summoned monster, after damage calculation: You can inflict damage to your opponent equal to the difference between the original ATK of that opponent's monster and this card, and if you do, destroy that opponent's monster.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Bloom Diva the Melodious Choir" });
