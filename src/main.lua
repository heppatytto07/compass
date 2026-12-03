
display.setStatusBar(display.HiddenStatusBar)
math.randomseed(os.time())

-- MUUTTUJAT

local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3)

local currentImage
local frameTimer
local dialogueIndex = 1

local dialogueText
local dialogueCharacter
local dialogueImage

local choiceObjects = {}
local cultistObjects = {}

-- KAIKKI TARINAN KOHTAUKSET

local acts = {

    intro = {
        frames = {
            {image = "kaytava.png", changeTime = 5000},
            {image = "kirjeputoaa.png", changeTime = 5000}
        }
    },

    act1 = {
        frames = {
            {image = "tyopaikka.png", changeTime = 5000},
            {image = "npctervehtii.png", changeTime = 5000}
        },

        dialogue = {
            {character = "???", image = "hahmo.png", text = "I see you've made it here!"},
            {character = "???", image = "hahmo.png", text = "Oh sorry, where are my manners!"},
            {character = "Sarah", image = "hahmo.png", text = "I'm Sarah! Come on in!"}
        }
    },

    act2 = {

        dialogue = {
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
        },

        choices = {"Yes", "No"}
    },

    act3 = {

        dialogue = {
            {character = "Sarah", image = "hahmo.png", text = "Which cultist is the most important?"}
        },

        cultists = {
            normal = "cultist.png",
            highlighted = "cultistHighlighted.png"
        }
    },

    goodEnding = {
        frames = {
            {image = "juhlinta1.png", changeTime = 5000},
            {image = "valaistuminen.png", changeTime = 5000},
            {image = "loppu.png", changeTime = 5000}
        }
    },

    badEnding = {
        frames = {
            {image = "suru.png", changeTime = 5000},
            {image = "uhraus.png", changeTime = 5000},
            {image = "peittyy.png", changeTime = 5000},
            {image = "kasvivaltaa.png", changeTime = 5000},
            {image = "pahaloppu1.png", changeTime = 5000}
        }
    }
}


-- APUFUNKTIOT

-- Poistaa kaikki valinnat

local function clearChoices()

    for i = #choiceObjects, 1, -1 do
        display.remove(choiceObjects[i])
        choiceObjects[i] = nil
    end

end


-- Poistaa kultistit

local function clearCultists()

    for i = #cultistObjects, 1, -1 do
        display.remove(cultistObjects[i])
        cultistObjects[i] = nil
    end

end


-- Tyhjentää näytön

local function clearScreen()

    if frameTimer then
        timer.cancel(frameTimer)
        frameTimer = nil
    end

    display.remove(currentImage)
    currentImage = nil

    display.remove(dialogueText)
    dialogueText = nil

    display.remove(dialogueCharacter)
    dialogueCharacter = nil

    display.remove(dialogueImage)
    dialogueImage = nil

    clearChoices()
    clearCultists()

end


-- NÄYTTÄÄ KUVAN

local function showImage(imageName)

    display.remove(currentImage)
    currentImage = nil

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

end


-- SIIRTYMÄ MUSTAN RUUDUN KAUTTA

local function transitionTo(nextAct)

    local fade = display.newRect(
        display.contentCenterX,
        display.contentCenterY,
        display.actualContentWidth,
        display.actualContentHeight
    )

    fade:setFillColor(0, 0, 0)
    fade.alpha = 0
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
                    display.remove(fade)
                end
            })

        end
    })

end


-- TOISTAA KOHTAUKSEN KUVAT

local function playFrames(frames, index, onComplete)

    index = index or 1

    if index > #frames then

        frameTimer = nil

        if onComplete then
            onComplete()
        end

        return
    end

    showImage(frames[index].image)

    frameTimer = timer.performWithDelay(
        frames[index].changeTime,

        function()

            frameTimer = nil

            playFrames(frames, index + 1, onComplete)

        end
    )

end


-- DIALOGI

local function showDialogue(dialogue, index, onComplete)

    index = index or 1

    clearChoices()

    if index > #dialogue then

        if onComplete then
            onComplete()
        end

        return
    end

    local line = dialogue[index]

    display.remove(dialogueText)
    display.remove(dialogueCharacter)
    display.remove(dialogueImage)

    dialogueText = nil
    dialogueCharacter = nil
    dialogueImage = nil

    -- Hahmon kuva

    if line.image then

        dialogueImage = display.newImageRect(
            line.image,
            250,
            350
        )

        if dialogueImage then
            dialogueImage.x = display.contentCenterX
            dialogueImage.y = display.contentCenterY - 80
        end

    end

    -- Dialogilaatikko

    local box = display.newRoundedRect(
        display.contentCenterX,
        display.contentHeight - 130,
        display.actualContentWidth - 40,
        180,
        15
    )

    box:setFillColor(0.05, 0.05, 0.05, 0.95)
    box:setStrokeColor(1, 1, 1)
    box.strokeWidth = 2

    table.insert(choiceObjects, box)

    -- Hahmon nimi

    dialogueCharacter = display.newText({
        text = line.character,
        x = display.contentCenterX,
        y = display.contentHeight - 195,
        font = native.systemFontBold,
        fontSize = 24
    })

    -- Dialogin teksti

    dialogueText = display.newText({
        text = line.text,
        x = display.contentCenterX,
        y = display.contentHeight - 120,
        width = display.actualContentWidth - 80,
        font = native.systemFont,
        fontSize = 20,
        align = "center"
    })

    -- Jatka dialogia koskettamalla

    local nextButton = display.newRect(
        display.contentCenterX,
        display.contentHeight - 35,
        display.actualContentWidth,
        70
    )

    nextButton.alpha = 0.01

    table.insert(choiceObjects, nextButton)

    nextButton:addEventListener("tap", function()

        display.remove(dialogueCharacter)
        display.remove(dialogueText)
        display.remove(dialogueImage)

        dialogueCharacter = nil
        dialogueText = nil
        dialogueImage = nil

        showDialogue(dialogue, index + 1, onComplete)

        return true

    end)

end


-- VALINNAT

local function showChoices(choices, callback)

    clearChoices()

    for i = 1, #choices do

        local button = display.newRoundedRect(
            display.contentCenterX,
            display.contentCenterY + (i - 1) * 90,
            250,
            65,
            12
        )

        button:setFillColor(0.2, 0.2, 0.2)
        button:setStrokeColor(1, 1, 1)
        button.strokeWidth = 2

        local text = display.newText({
            text = choices[i],
            x = button.x,
            y = button.y,
            font = native.systemFontBold,
            fontSize = 24
        })

        table.insert(choiceObjects, button)
        table.insert(choiceObjects, text)

        button:addEventListener("tap", function()

            clearChoices()

            callback(i)

            return true

        end)

    end

end


-- SOPIMUS

local function showContract()

    showImage("sopimus.png")

end


-- LOPUT

local function startGoodEnding()

    transitionTo(function()

        playFrames(acts.goodEnding.frames)

    end)

end


local function startBadEnding()

    transitionTo(function()

        playFrames(acts.badEnding.frames)

    end)

end


-- KUKAN VALINTA

local function chooseFlower(choice)

    if choice == 1 then

        ateFlower = true

        print("You ate the flower!")

        transitionTo(function()

            playFrames(acts.act3.frames or {}, 1, function()

                showDialogue(
                    acts.act3.dialogue,
                    1,
                    function()
                        showCultists()
                    end
                )

            end)

        end)

    else

        ateFlower = false

        print("You refused the flower!")

        startBadEnding()

    end

end


-- KULTISTIEN NÄYTTÄMINEN

function showCultists()

    clearCultists()

    local positions = {
        display.contentCenterX - 200,
        display.contentCenterX,
        display.contentCenterX + 200
    }

    for i = 1, 3 do

        local imageName = acts.act3.cultists.normal

        if i == correctCultist then
            imageName = acts.act3.cultists.highlighted
        end

        local cultist = display.newImageRect(
            imageName,
            130,
            200
        )

        if cultist then

            cultist.x = positions[i]
            cultist.y = display.contentCenterY

            cultist:addEventListener("tap", function()

                chooseCultist(i)

                return true

            end)

            table.insert(cultistObjects, cultist)

        end

    end

end


-- KULTISTIN VALINTA

local function chooseCultist(selectedCultist)

    clearCultists()

    if selectedCultist == correctCultist then

        print("Oikea kultisti!")

        score = score + 1

        startGoodEnding()

    else

        print("Väärä kultisti!")

        startBadEnding()

    end

end


-- ALOITUS JA TARINAN ETENEMINEN

local function startAct2()

    transitionTo(function()

        showDialogue(
            acts.act2.dialogue,
            1,
            function()

                playFrames(
                    acts.act2.frames,
                    1,
                    function()

                        showDialogue(
                            acts.act2.dialogue2,
                            1,
                            function()

                                showChoices(
                                    acts.act2.choices,
                                    chooseFlower
                                )

                            end
                        )

                    end
                )

            end
        )

    end)

end


local function startAct1()

    transitionTo(function()

        playFrames(
            acts.act1.frames,
            1,
            function()

                showDialogue(
                    acts.act1.dialogue,
                    1,
                    startAct2
                )

            end
        )

    end)

end


local function startIntro()

    transitionTo(function()

        playFrames(
            acts.intro.frames,
            1,
            startAct1
        )

    end)

end


-- PELIN KÄYNNISTYS

-- Poista testikäynnistys ja käynnistä koko tarina:

startIntro()

-- Jos haluat testata pahaa loppua,
-- kommentoi yllä oleva startIntro()
-- ja käytä tätä:
-- startBadEnding()
