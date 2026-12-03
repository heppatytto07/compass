
display.setStatusBar(display.HiddenStatusBar)
math.randomseed(os.time())

-- Muuttujat
local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3)

local currentImage
local frameTimer

-- Taulukko kaikille tarinan kohtauksille
local acts = {
    intro = {
        frames = {
<<<<<<< Updated upstream
            {image = "kaytava.png", changeTime = 5000},
            {image = "kirjeputoaa.png", changeTime = 5000}
=======
            { image = "kaytava.png", changeTime = 5000 },
            { image = "kirjeputoaa.png", changeTime = 5000 },
            { image = "images/kirje1.png", changeTime = 5000 }
>>>>>>> Stashed changes
        }
    },

    act1 = {
        frames = {
<<<<<<< Updated upstream
            {image = "tyopaikka.png", changeTime = 5000},
            {image = "npctervehtii.png", changeTime = 5000}
        },

        dialogue = {
            {character = "???", image = "hahmo.png", text = "I see you've made it here!"},
            {character = "???", image = "hahmo.png", text = "Oh sorry, where are my manners!"},
            {character = "Sarah", image = "hahmo.png", text = "I'm Sarah! Come on in!"}
=======
            { image = "tyopaikka.png", changeTime = 5000 },
            { image = "npctervehtii.png", changeTime = 5000 }
        },

        dialogue = {
            { character = "???", image = "hahmo.png", text = "I see you've made it here!" },
            { character = "???", image = "hahmo.png", text = "Oh sorry, where are my manners!" },
            { character = "Sarah", image = "hahmo.png", text = "I'm Sarah! Come on in!" }
>>>>>>> Stashed changes
        }
    },

    act2 = {
        dialogue = {
<<<<<<< Updated upstream
            {character = "Player", text = "Where exactly will my workspace be?"},
            {character = "Sarah", image = "hahmo.png", text = "Where's your workspace? I doubt you'll be needing that hahah!"},
            {character = "Sarah", image = "hahmo.png", text = "Oh don't look so concerned, everything's going to go just fine!"}
        },

        frames = {
            {image = "pimeys.png", changeTime = 5000},
            {image = "kukanesittely.png", changeTime = 5000},
            {image = "kukka.png", changeTime = 5000}
        },

        dialogue2 = {
            {character = "Player", text = "Wha-at? Woah that is so beautiful"},
            {character = "Sarah", image = "hahmo.png", text = "This flower will awaken your sleeping skills. Will you eat it?"}
=======
            { character = "Player", text = "Where exactly will my workspace be?" },
            { character = "Sarah", image = "hahmo.png", text = "Where's your workspace? I doubt you'll be needing that hahah!" },
            { character = "Sarah", image = "hahmo.png", text = "Oh don't look so concerned, everything's going to go just fine!" }
        },

        frames = {
            { image = "pimeys.png", changeTime = 5000 },
            { image = "kukanesittely.png", changeTime = 5000 },
            { image = "kukka.png", changeTime = 5000 }
        },

        dialogue2 = {
            { character = "Player", text = "Wha-at? Woah that is so beautiful" },
            { character = "Sarah", image = "hahmo.png", text = "This flower will awaken your sleeping skills. Will you eat it?" }
>>>>>>> Stashed changes
        },

        choices = {"Yes", "No"}
    },

    act3 = {
        dialogue = {
<<<<<<< Updated upstream
            {character = "Sarah", image = "hahmo.png", text = "Which cultist is the most important?"}
=======
            { character = "Sarah", image = "hahmo.png", text = "Which cultist is the most important?" }
>>>>>>> Stashed changes
        },

        cultists = {
            normal = "cultist.png",
            highlighted = "cultistHighlighted.png"
        }
    },

    goodEnding = {
        frames = {
<<<<<<< Updated upstream
            {image = "juhlinta.png", changeTime = 5000},
            {image = "valaistuminen.png", changeTime = 5000},
            {image = "loppu.png", changeTime = 5000}
=======
            { image = "juhlinta.png", changeTime = 5000 },
            { image = "valaistuminen.png", changeTime = 5000 },
            { image = "loppu.png", changeTime = 5000 }
>>>>>>> Stashed changes
        }
    },

    badEnding = {
        frames = {
<<<<<<< Updated upstream
            {image = "suru.png", changeTime = 5000},
            {image = "uhraus.png", changeTime = 5000},
            {image = "peittyy.png", changeTime = 5000},
            {image = "kasvivaltaa.png", changeTime = 5000},
            {image = "pahaloppu1.png", changeTime = 5000}
=======
            { image = "suru.png", changeTime = 5000 },
            { image = "uhraus.png", changeTime = 5000 },
            { image = "peittyy.png", changeTime = 5000 },
            { image = "kasvivaltaa.png", changeTime = 5000 },
            { image = "huonoloppu.png", changeTime = 5000 }
>>>>>>> Stashed changes
        }
    }
}

<<<<<<< Updated upstream
-- Funktiot

-- Tyhjentää näytön
local function clearScreen()
=======
-- FUNKTIOT

local function clearScreen()
    -- Varmistaa ettei näytöllä ole mitään
>>>>>>> Stashed changes

    if frameTimer then
        timer.cancel(frameTimer)
        frameTimer = nil
    end
<<<<<<< Updated upstream

    if currentImage then
        currentImage:removeSelf()
        currentImage = nil
    end
=======
>>>>>>> Stashed changes

    if currentImage then
        currentImage:removeSelf()
        currentImage = nil
    end
end

<<<<<<< Updated upstream
-- Siirtymä mustan ruudun kautta
local function transitionTo(nextAct)
=======
local function transitionTo(nextAct)
    -- Käsittelee siirtymät (black screen)
>>>>>>> Stashed changes

    local fade = display.newRect(
        display.contentCenterX,
        display.contentCenterY,
        display.actualContentWidth,
        display.actualContentHeight
    )

    fade:setFillColor(0, 0, 0)
    fade.alpha = 0

<<<<<<< Updated upstream
    fade:toFront()

    transition.to(fade, {
        time = 700,
        alpha = 1,

        onComplete = function()

            clearScreen()
            nextAct()

            transition.to(fade, {
                time = 700,
                alpha = 0,

                onComplete = function()
                    fade:removeSelf()
                end
            })

        end
    })
=======
    transition.to(fade, {
        time = 700,
        alpha = 1,

        onComplete = function()
            clearScreen()
            nextAct()
            fade:toFront()

            transition.to(fade, {
                time = 700,
                alpha = 0,
>>>>>>> Stashed changes

                onComplete = function()
                    display.remove(fade)
                end
            })
        end
    })
end

<<<<<<< Updated upstream
-- Näyttää kuvan
local function showImage(imageName)

    if currentImage then
        currentImage:removeSelf()
=======
local function showImage(imageName)
    -- Näyttää kuvan

    if currentImage then
        display.remove(currentImage)
>>>>>>> Stashed changes
        currentImage = nil
    end

    currentImage = display.newImageRect(
        imageName,
        display.actualContentWidth,
        display.actualContentHeight
    )

    if currentImage then
        currentImage.x = display.contentCenterX
        currentImage.y = display.contentCenterY
    else
        print("Kuvaa ei löytynyt: " .. imageName)
    end
<<<<<<< Updated upstream

=======
end

local function playFrames()
    -- Toistaa animaation sequencea käyttämällä showImage-funktiota
>>>>>>> Stashed changes
end

-- Toistaa kohtauksen kuvat järjestyksessä
local function playFrames(frames, index)

    index = index or 1

    -- Jos kaikki kuvat on näytetty, lopetetaan
    if index > #frames then
        frameTimer = nil
        return
    end

    -- Näytetään nykyinen kuva
    showImage(frames[index].image)

    -- Ajastetaan seuraavan kuvan näyttäminen
    frameTimer = timer.performWithDelay(
        frames[index].changeTime,

        function()
            frameTimer = nil
            playFrames(frames, index + 1)
        end
    )

end

-- Näyttää dialogin
local function showDialogue()
<<<<<<< Updated upstream
    -- Dialogi lisätään myöhemmin
=======
    -- Näyttää dialogin
>>>>>>> Stashed changes
end

-- Näyttää valinnat
local function showChoices()
<<<<<<< Updated upstream
    -- Valinnat lisätään myöhemmin
end

-- Näyttää sopimuksen
local function showContract()

    showImage("sopimus.png")
=======
    -- Näyttää valinnat/vaihtoehdot
end

local function showContract()
    -- Näyttää sopimuksen
>>>>>>> Stashed changes

    showImage("sopimus.png")
end

-- Käynnistää hyvän lopun
local function startGoodEnding()

    transitionTo(function()
        playFrames(acts.goodEnding.frames)
    end)

end

-- Käynnistää pahan lopun
local function startBadEnding()

    transitionTo(function()
        playFrames(acts.badEnding.frames)
    end)

end

-- Kultistin valinta
local function chooseCultist(selectedCultist)

    if selectedCultist == correctCultist then

        print("Oikea kultisti!")
        score = score + 1

        startGoodEnding()

    else

        print("Väärä kultisti!")
        startBadEnding()

    end

end

-- TESTI:
-- Käynnistää pahan lopun automaattisesti,
-- kun peli käynnistetään.
-- Poista tämä testauksen jälkeen!

startBadEnding()
