
display.setStatusBar(display.HiddenStatusBar)
math.randomseed(os.time())

-- Muuttujat
local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3)

local currentImage
local frameTimer

local showStartScreen, startIntro, startAct1, startAct2, startAct3, startEnding, chooseCultist

-- Lataa aaniefektit
local clickSound = audio.loadSound( "../aanet/allekirjoitus.mp3" )
local clickSound2 = audio.loadSound( "../aanet/kirje.mp3" )
local clickSound3 = audio.loadSound( "../aanet/ovenavaus.mp3" )
local clickSound4 = audio.loadSound( "../aanet/kasvit.mp3" )
local clickSound5 = audio.loadSound( "../aanet/huuto.mp3" )

-- Lataa aloitusruudun taustamusiikki
local menuMusic = audio.loadStream("../aanet/aloitusruutu.mp3")
local menuMusicChannel

-- Musiikki kohtauksesta työpaikka kohtaukseen Sara
local backgroundMusic = audio.loadStream("../aanet/voiharminpaikka.mp3")
local backgroundChannel

-- Musiikki kukkakohtaukseen
local flowerMusic = audio.loadStream("../aanet/toisa.mp3")
local flowerChannel

-- Musiikki hyvään loppuun
local goodEndingMusic = audio.loadStream("../aanet/askensio.mp3")
local goodEndingChannel

--Musiikki pahaan loppuun
local badEndingMusic = audio.loadStream("../aanet/pahaloppu.mp3")
local badEndingChannel

-- Musta tausta, joka nakyy jos kuvaa ei ole
local blackBackground = display.newRect(
    display.contentCenterX,
    display.contentCenterY,
    display.actualContentWidth,
    display.actualContentHeight
)

blackBackground:setFillColor(0, 0, 0)
blackBackground:toBack()


-- Taulukko kaikille tarinan kohtauksille
local acts = {

    startScreen = {
        image = "../kuvat/aloitusruutu.png"
    },

    intro = {
        frames = {
            {image = "../kuvat/kaytava.png", changeTime = 5000},
            {image = "../kuvat/kirjeputoaa.png", changeTime = 1000}
        },

        dialogue = {
            {character = "Player", text = "Man, job hunting is soul crushing. I wish somebody would have faith in me. Anybody!"},
            {character = "Player", text = "Oh, what's this?"},
            {character = "Player", text = "A contract!? Finally, this is my chance!"}
        }
    },

    act1 = {
        frames = {
            {image = "../kuvat/tyopaikka.png", changeTime = 5000},
            {image = "../kuvat/ovi1.png", changeTime = 5000},
            {image = "../kuvat/npcavaa.png", changeTime = 5000},
            {image = "../kuvat/npctervehtii.png", changeTime = 5000}
        },

        dialogue2 = {
            {character = "Player", text = "This should be it. Looks a bit sketchy, though.. Maybe I'm in the wrong place?"},
        },

        dialogue = {
            {character = "???", image = "../kuvat/hahmo.png", text = "I see you've made it here!"},
            {character = "???", image = "../kuvat/hahmo.png", text = "Oh sorry, where are my manners!"},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "I'm Sarah! Come on in!"}
        }
    },

    act2 = {
        dialogue = {
            {character = "Player", text = "Where exactly will my workspace be?"},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Where's your workspace? I doubt you'll be needing that hahah!"},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Oh don't look so concerned, everything's going to go just fine!"}
        },

        frames = {
            {image = "../kuvat/pimeys.png", changeTime = 3000},
            {image = "../kuvat/kukanesittely.png", changeTime = 5000},
            {image = "../kuvat/kukka.png", changeTime = 3000}
        },

        dialogue2 = {
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Behold."},
            {character = "Player", text = "Wha-at? Woah that is so beautiful"},
            {character = "Player", text = "But I don't understand.. What about the job?"},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "I can see that you are perplexed. We offer you a gift much greater than employment. We offer you ENLIGHTENMENT."}
        },

        dialogue3 = {
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "If you want to see like I see, you must consume the gift of enlightenment."},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Eat flower?"}
        },

        choices = {"Yes", "No"}
    },

    act3 = {
        dialogue = {
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "I see you have made your stance clear. You must now proceed and show us what you see."},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Show me the most enlightened"}
        },

        cultists = {
            normal = "../kuvat/cultist.png",
            highlighted = "../kuvat/cultistHighlighted.png"
        }
    },

     goodEnding = {
        frames = {
            {image = "../kuvat/juhlinta.png", changeTime = 5000},
            {image = "../kuvat/valaistuminen.png", changeTime = 5000},
            {image = "../kuvat/loppu.png", changeTime = 1000}
        },

        dialogue = {
            {
                character = "Cultist",
                text = "Rejoice! You have the gift of enlightenment!"
            },
            {
                character = "Player",
                text = "This is amazing! I can feel my power growing! A HAHA"
            }
        }
    },

    badEnding = {
        frames = {
            {image = "../kuvat/suru.png", changeTime = 5000},
            {image = "../kuvat/uhraus.png", changeTime = 5000},
            {image = "../kuvat/peittyy.png", changeTime = 5000},
            {image = "../kuvat/kasvivaltaa.png", changeTime = 5000},
            {image = "../kuvat/pahaloppu1.png", changeTime = 1000}
        },

        dialogue = {
            {
                character = "Cultist",
                text = "You have failed us. You are not worthy of the gift of enlightenment."
            },
            {
                character = "Cultist",
                text = "No matter. We have another use for you."
            },
            {
                character = "Player",
                text = "No, Wait! What are you doing? Oh God, make it stop!"
            },
            {
                character = "Player",
                text = "I-I can't move! It hurts. Please, h-help me..."
            }
        }
    }
}
-- Funktiot

-- Tyhjentaa nayton
local function clearScreen()

    if frameTimer then
        timer.cancel(frameTimer)
        frameTimer = nil
    end

    if currentImage then
        currentImage:removeSelf()
        currentImage = nil
    end
end

-- Siirtyma mustan ruudun kautta
local function transitionTo(nextAct)

    local fade = display.newRect(
        display.contentCenterX,
        display.contentCenterY,
        display.actualContentWidth,
        display.actualContentHeight
    )

    fade:setFillColor(0, 0, 0)
    fade.alpha = 0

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

                onComplete = function()
                    fade:removeSelf()
                end
            })

        end
    })  
end

-- Nayttaa kuvan
local function showImage(imageName)

    if currentImage then
        currentImage:removeSelf()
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
        print("Kuvaa ei loytynyt: " .. imageName)
    end
end

-- Toistaa kohtauksen kuvat jarjestyksessa
local function playFrames(frames, index, onComplete)

    index = index or 1

    -- Jos kaikki kuvat on naytetty, lopetetaan
    if index > #frames then
        frameTimer = nil

		if onComplete then
			onComplete()
		end

        return
    end

    -- Naytetaan nykyinen kuva
    showImage(frames[index].image)
    -- Kaynnista kukkakohtauksen musiikki pimeys-kuvassa
    if frames[index].image == "../kuvat/pimeys.png" then
        flowerChannel = audio.play(flowerMusic, {
            channel = 3,
            loops = -1
        })
    end
    -- Soittaa kirjeen putoamisäänen
    if frames[index].image == "../kuvat/kirjeputoaa.png" then
        audio.play(clickSound2)
    end

    -- Soittaa oven avaamisen äänen
    if frames[index].image == "../kuvat/npcavaa.png" then
        audio.play(clickSound3)
    end
    -- Soittaa kasvien äänen
    if frames[index].image == "../kuvat/uhraus.png" then
        audio.play(clickSound4)
    end
    -- Soittaa kasvien äänen
    if frames[index].image == "../kuvat/peittyy.png" then
        audio.play(clickSound4)     
    end

    -- Soittaa huudon äänen
    if frames[index].image == "../kuvat/kasvivaltaa.png" then       
        audio.play(clickSound5)     
    end
    -- Ajastetaan seuraavan kuvan nayttaminen
    frameTimer = timer.performWithDelay(
        frames[index].changeTime,

        function()
            frameTimer = nil
            playFrames(frames, index + 1, onComplete)
        end)
end

-- Nayttaa valinnat
local function showChoices(choices, box, name, text, portrait)

	local chosen = false
	
	local choice1 = display.newText(
		choices[1],
		display.contentCenterX - 50,
		display.contentHeight - 55,
		native.systemFontBold,
		28
	)

	local choice2 = display.newText(
		choices[2],
		display.contentCenterX + 125,
		display.contentHeight - 55,
		native.systemFontBold,
		28
	)

	choice1:addEventListener("tap", function()
        -- Pysayta kukkakohtauksen musiikki

        if chosen then
            return true
        end

		chosen = true
		choice1:removeSelf()
		choice2:removeSelf()
        box:removeSelf()
        name:removeSelf()
        text:removeSelf()
        if portrait then 
            portrait:removeSelf() 
        end

    ateFlower = true
    score = score + 1

    -- Kaynnista kukan syomisen musiikki
    flowerChannel = audio.play(flowerMusic, {
        channel = 3,
        loops = -1
    })

    transitionTo(startAct3)
    end)
        choice2:addEventListener("tap", function()
            -- Pysayta kukkakohtauksen musiikki
            
            if chosen then
                return true
            end

            chosen = true
            choice1:removeSelf()
            choice2:removeSelf()
            box:removeSelf()
            name:removeSelf()
            text:removeSelf()
            if portrait then 
                portrait:removeSelf() 
            end

            ateFlower = false
            score = score - 1

            transitionTo(startAct3)
        end)

end

-- Nayttaa dialogin
local function showDialogue(dialogue, index, onComplete, showChoice)    
	index = index or 1

	if index > #dialogue then
		if onComplete then
			onComplete()
		end
		return
	end

	local box = display.newRect(
		display.contentCenterX,
		display.contentHeight - 125,
		display.contentWidth - 60,
		180
	)

	box:setFillColor(0, 0, 0, 0.8)

	local name = display.newText(
		dialogue[index].character,
		display.contentCenterX - 300,
		display.contentHeight - 190,
		native.systemFontBold,
		22
	)

	--Hahmon kuvan naytto
	local portrait

    if dialogue[index].image then		
        portrait = display.newImageRect(
                dialogue[index].image,
                120,
                140
            )

        portrait.x = display.contentCenterX - 300
        portrait.y = display.contentHeight - 100
    end

	local text = display.newText({
		text = dialogue[index].text,
        x = display.contentCenterX + 50,
        y = display.contentHeight - 100,
        width = display.contentWidth - 500,
        font = native.systemFont,
        fontSize = 22,
        align = "center"
	})

	if showChoice and index == #dialogue then
        showChoices(showChoice, box, name, text, portrait)
    else
        box:addEventListener("tap", function()

        name:removeSelf()
        text:removeSelf()

        if portrait then
            portrait:removeSelf()
        end

        box:removeSelf()

        if index == #dialogue then

            if onComplete then
                onComplete()
            end

        else

        showDialogue(dialogue, index + 1, onComplete, showChoice) end
        end)
    end
end
-- Nayttaa sopimuksen
local function showContract()

    local contract = display.newImageRect(
        "../kuvat/kirje1.png",
        500,
        600
    )

    contract.x = display.contentCenterX
    contract.y = display.contentCenterY

   showDialogue(
        {acts.intro.dialogue[3]},
        1,
        function()

        -- Soittaa aaniefektin napin painalluksesta
        audio.play(clickSound)

        -- Poista nappi ja alkuperainen kuva
        contract:removeSelf()

        -- Nayttaa allekirjoitetun sopimuksen
        local signedContract = display.newImageRect(
            "../kuvat/kirje2.png",
            500,
            600
        )

        signedContract.x = display.contentCenterX
        signedContract.y = display.contentCenterY

        -- Odottaa 1,5 sekuntia ennen siirtymista
        timer.performWithDelay(1500, function()

            signedContract:removeSelf()
            transitionTo(startAct1)

        end)
    end)
end
--Nayttaa kirjeen kun ruutua painetaan
local function showLetter()

	if currentImage then

	local clicked = false --Estaa klikkaamisen uudelleen

		currentImage:addEventListener("tap", function()
			
			if not clicked then
				clicked = true
				showContract()
			end
		end)
	end
end

local function showCultists()
    local cultistImages = {}
    local chosen = false

    for i = 1, 3 do

        local image = acts.act3.cultists.normal

        if ateFlower and i == correctCultist then
            image = acts.act3.cultists.highlighted
        end

        cultistImages[i] = display.newImageRect(
            image,
            180,
            250
        )

        cultistImages[i].x = display.contentCenterX + (i - 2) * 220
        cultistImages[i].y = display.contentCenterY

        cultistImages[i]:addEventListener("tap", function()

            if chosen then
                return true
            end

            chosen = true

            for j = 1, 3 do
                cultistImages[j]:removeSelf()
            end

            chooseCultist(i)

            return true
        end)

    end
end

-- Kultistin valinta
function chooseCultist(selectedCultist)

    if selectedCultist == correctCultist then

        print("Oikea kultisti!")
        score = score + 1

    else

        print("Vaara kultisti!")
		score = score -1

    end

	transitionTo(startEnding)

end

local function showMainMenuButton()
     local button = display.newRect(
        display.contentCenterX + 400,
        display.contentCenterY + 205,
        180,
        60
    )

    button:setFillColor(1, 1, 1, 1)

    local buttonText = display.newText(
    "MAIN MENU",
    button.x,
    button.y,
    native.systemFontBold,
    22
    )
    buttonText:setFillColor(0, 0, 0, 1)

    button:addEventListener("tap", function()
        button:removeSelf()
        buttonText:removeSelf()

        score = 0
        ateFlower = false
        correctCultist = math.random(1, 3)

        transitionTo(showStartScreen)
    end)
end


-- Tarina
function showStartScreen()
    clearScreen()

    -- Pysäytä hyvän lopun musiikki
    if goodEndingChannel then
        audio.stop(goodEndingChannel)
        goodEndingChannel = nil
    end

    -- Pysäytä huonon lopun musiikki
    if badEndingChannel then
        audio.stop(badEndingChannel)
        badEndingChannel = nil
    end

    showImage(acts.startScreen.image)

    -- Kaynnista taustamusiikki
    if not menuMusicChannel then
        menuMusicChannel = audio.play(menuMusic, {
            channel = 1,
            loops = -1
        })
    end

    local startButton = display.newRect(
        display.contentCenterX,
        display.contentCenterY + 200,
        180,
        60
    )

    startButton:setFillColor(1, 1, 1, 1)

    local startText = display.newText(
        "START",
        startButton.x,
        startButton.y,
        native.systemFontBold,
        26
    )
    startText:setFillColor(0, 0, 0, 1)

    startButton:addEventListener("tap", function()
        startButton:removeSelf()
        startText:removeSelf()

        -- Pysayta aloitusruudun musiikki
        if menuMusicChannel then
            audio.stop(menuMusicChannel)
            menuMusicChannel = nil
        end

        transitionTo(startIntro)
    end)
end

function startIntro()
	 -- Kaytavakuva
    showImage(acts.intro.frames[1].image)

    showDialogue(
        {acts.intro.dialogue[1]},
        1,
        function()

            -- Kirjeen putoamiskuva
            showImage(acts.intro.frames[2].image)
            audio.play(clickSound2)

            showDialogue(
                {acts.intro.dialogue[2]},
                1,
                function()
                    showLetter()
                end
            )

        end
    )
end

function startAct1()
    clearScreen()

    -- Kaynnista taustamusiikki
    backgroundChannel = audio.play(backgroundMusic, {
        channel = 2,
        loops = -1
    })

    -- Ensimmainen kuva ja dialogi
    showImage(acts.act1.frames[1].image)

    showDialogue(acts.act1.dialogue2, 1, function()

        -- Loput kuvat normaalisti
        playFrames(acts.act1.frames, 2, function()

            showDialogue(acts.act1.dialogue, 1, function()

                -- Musiikki pysahtyy vasta dialogien jalkeen
                if backgroundChannel then
                    audio.stop(backgroundChannel)
                    backgroundChannel = nil
                end

                transitionTo(startAct2)

            end)
        end)
    end)
end

function startAct2()
    -- Alun dialogi
    showDialogue(acts.act2.dialogue, 1, function()

        -- Kuva 1: pimeys
        showImage(acts.act2.frames[1].image)

        -- Kaynnista kukkakohtauksen musiikki
        flowerChannel = audio.play(flowerMusic, {
            channel = 3,
            loops = -1
        })

        timer.performWithDelay(3000, function()

            -- Kuva 2: kukan esittely
            showImage(acts.act2.frames[2].image)

            showDialogue(acts.act2.dialogue2, 1, function()

                -- Kuva 3: kukka
                showImage(acts.act2.frames[3].image)

                showDialogue(
                    acts.act2.dialogue3,
                    1,
                    nil,
                    acts.act2.choices
                )

            end)
        end)
    end)
end

function startAct3()
	showDialogue(acts.act3.dialogue, 1, function()
        showCultists()
    end)
end


-- Loppukohtaus pisteiden perusteella

function startEnding()

    -- Pysäytä kukkakohtauksen musiikki
    audio.stop(3)
    flowerChannel = nil

    if score >= 1 then

        -- HYVÄ LOPPU
        goodEndingChannel = audio.play(goodEndingMusic, {
            channel = 4,
            loops = -1
        })

        transitionTo(function()

            -- Juhlinta-kuva
            showImage(acts.goodEnding.frames[1].image)

            showDialogue(
                {acts.goodEnding.dialogue[1]},
                1,
                function()

                    -- Valaistuminen-kuva
                    showImage(acts.goodEnding.frames[2].image)

                    showDialogue(
                        {acts.goodEnding.dialogue[2]},
                        1,
                        function()

                            -- Loppukuva
                            showImage(acts.goodEnding.frames[3].image)

                            timer.performWithDelay(1000, function()
                                showMainMenuButton()
                            end)

                        end
                    )

                end
            )

        end)

    else

        -- HUONO LOPPU
        badEndingChannel = audio.play(badEndingMusic, {
            channel = 4,
            loops = -1
        })

        transitionTo(function()

            -- Kuva 1: suru
            showImage(acts.badEnding.frames[1].image)

            showDialogue(
                {acts.badEnding.dialogue[1]},
                1,
                function()

                    -- Kuva 2: uhraus
                    showImage(acts.badEnding.frames[2].image)

                    showDialogue(
                        {acts.badEnding.dialogue[2]},
                        1,
                        function()

                            -- Kuva 3: peittyy
                            showImage(acts.badEnding.frames[3].image)
                                audio.play(clickSound4)
                            showDialogue(
                                {acts.badEnding.dialogue[3]},
                                1,
                                function()

                                    -- Kuva 4: kasvivaltaa
                                    showImage(acts.badEnding.frames[4].image)
                                    audio.play(clickSound5)
                                    showDialogue(
                                        {acts.badEnding.dialogue[4]},
                                        1,
                                        function()
                                        -- Viimeinen kuva
                                        showImage(acts.badEnding.frames[5].image)

                                        timer.performWithDelay(1000, function()
                                            showMainMenuButton()
                                        end)

                                    end)

                                end
                            )

                        end
                    )

                end
            )

        end)

    end
end

-- Aloittaa pelin
showStartScreen()
