//
//  ListaViewModel.swift
//  ORDINARIO
//
//  Created by win603 on 01/12/25.
//

import Foundation

struct ListaViewModel {
    func getLista() -> [Lista] {
        
        var lista: [Lista] = [
            Lista(id: 1, name:"Tanjiro Kamado",age:16, gender:"Male", race: "Human", img:"tanjiro", quote:"Work at it. All I can do is work hard! That´s the story of my life!"),
            Lista(id: 1, name:"Nezuko Kamado",age:14,gender:"Female",race:"Demon",img: "nezuko", quote:"Humans are to be protected and saved... I will never hurt them."),
            Lista(id: 3, name:"Giyu Tomioka",age:21,gender:"Male",race:"Human", img: "giyu",quote:"Feel the rage. The powerful, pure rage of not being able to forgive will become your unswerving drive to take action."),
            Lista(id: 4, name:"Sakonji Urokodaki",age:70,gender:"Male",race:"Human",img:"sakonji",quote:"Remember to take a long breath so the oxygen flows into every cell in your body."),
            Lista(id: 5, name:"Sabito",age:13,gender:"Male",race:"Human",img:"sabito",quote:"You have to make sure you never forget any of the secrets Urokodaki taught you! Pound it into the marrow of your bones!"),
            Lista(id: 6, name:"Makomo",age:12,gender:"Female",race:"Human", img:"makomo",quote:"Train until it kills you. Because really, when you get down to it, there´s nothing else you can do."),
            Lista(id: 7, name:"Hand Demon",age:47,gender:"Male",race:"Demon", img:"handdemon",quote:"I´ve been here so long... that dynasties have risen and fallen! Again and again! All while I´ve been trapped here! Unforgivable! Unforgivable!"),
            Lista(id: 8, name:"Genya Shinazugawa",age:16,gender:"Male",race:"Human",img:"genya", quote:"I´ll do it. I´m gonna do it. I have to do it. Think only about winning. I will not let my brother, or my master, or any of my comrades die!"),
            Lista(id: 9, name:"Zenitsu Agatsuma",age:16,gender:"Male",race:"Human", img:"zenitsu",quote:"I hate myself more than anyone. I always think I have to get my act together, but I end up cowering, running away, sniveling. I want to change. I want to be a competent person."),
            Lista(id: 10, name:"Inosuke Hashibira",age:15,gender:"Male",race:"Human",img:"inosuke",quote:"Everything that dies returns to the earth, but crying won´t bring any of them back, so no matter how frusturated you feel, don´t cry!"),
            Lista(id: 11, name:"Aoi Kanzaki",age:16,gender:"Female",race:"Human", img:"aoi",quote:"Compared to you guys, I´m not so important, so thanks aren´t necessary. I survived selection due to pure luck. Since then I´ve been afraid to fight, so I´m a coward."),
            Lista(id: 12, name:"Kanao Tsuyuri",age:16,gender:"Female",race:"Human",img:"kanao",quote:"Somehow I feel the people I care for and those important to me will still be alive tomorrow. But that´s just my hope and there´s no way I can promise that with any certainty."),
            Lista(id: 13, name:"Swamp Demon",age:0,gender:"Male",race:"Demon",img:"swampdemon",quote:"Don´t interfere! You´ll ruin the girl´s freshness! She gets less and less tasty with each moment that passes!"),
            Lista(id: 14, name:"Muzan Kibutsuji",age:10000,gender:"Male",race:"Demon",img:"muzan",quote:"The one thing I hate is \"change\". Changes in circumstances. Changes in body. Changes in emotion. In most cases, every change is \"degradation\". It is decline. The one thing I like is \"permanence\". If something doesn´t change for an eternity. It´s in a perfect state."),
            Lista(id: 15, name:"Tamayo",age:500,gender:"Female",race:"Demon",img:"tamayo",quote:"I don´t need to be stronger than you to kill you. I can just make you weaker. Just as you´ll do whatever it takes to stay alive, I... No, we, will do whatever it takes to kill you"),
            Lista(id: 16, name:"Yushiro",age:35,gender:"Male",race:"Demon",img:"yushiro",quote:"Someone who never gives to others will someday become unable to receive anything from them."),
            Lista(id: 17, name:"Susamaru",age:0,gender:"Female",race:"Demon",img:"susumaru",quote:"Let´s keep playing until dawn! Until your life ends"),
            Lista(id: 18, name:"Yahaba",age:0,gender:"Male",race:"Demon",img:"yahaba",quote:"How will we kill them? Brutally of course!"),
            Lista(id: 19, name:"Kyogai",age:0,gender:"Male",race:"Demon",img:"kyogai",quote:"Demons... Exist for a purpose."),
            Lista(id: 20, name:"Shinobu Kocho",age:18,gender:"Female",race:"Human",img:"shinobu",quote:"I once believed that the road of happiness continued forever and ever into the distance. When it was destroyed, I realized for the first time that it lies upon a thin sheet of glass."),
            Lista(id: 21, name:"Murata",age:21,gender:"Male",race:"Human",img:"murata",quote:"Tomioka remembered my name... We were together since the Final Selection too...! I know there´s a huge difference between us but we were in the same batch, man...!"),
            Lista(id: 22, name:"Spider Son",age:0,gender:"Male",race:"Demon",img:"spiderson",quote:"There´s nothing to be afraid of. When the poison runs throughout your system and you become a spider, your mind will be gone."),
            Lista(id: 23, name:"Spider Daughter",age:0,gender:"Female",race:"Demon",img:"spiderdaughter",quote:"I only ever worried about myself. They were dumb, but I was different. But now I´ve messed up!"),
            Lista(id: 24, name:"Spider Mother",age:0,gender:"Female",race:"Demon",img:"spidermother",quote:"Arrgh! Die! Die! Die now! If you don´t, I´ll suffer an awful fate!"),
            Lista(id: 25, name:"Spider Father",age:0,gender:"Male",race:"Demon",img:"spiderfather",quote:"Stay away... from... my... family!")
        ]
 

        
        return lista
    }
}


