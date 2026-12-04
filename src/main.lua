
display.setStatusBar(display.HiddenStatusBar)
math.randomseed(os.time())

-- Muuttujat
local score = 0
local ateFlower = false
local correctCultist = math.random(1, 3)

local currentImage
local frameTimer

local startAct1, startAct2, startAct3, startEnding, chooseCultist

-- Taulukko kaikille tarinan kohtauksille
--Vaihtakaa nimesta kuvat/ jalkeen tuleva osuus oikean kuvan nimeksi!
--Ja varmistakaa etta kuvat on kuvat kansiossa!
--Jos dialogia tarvitsee muuttaa niin text = jalkeen tulevaa tekstia voi muokata vapaasti, character on puhujan nimi jos tarvitsee vaihtaa
--Myos changeTime arvoa (eli kauanko kuva on naytolla) saa vaihtaa, nyt 5000 = 5 sekuntia
local acts = {
    intro = {
        frames = {
            {image = "../kuvat/aloitusruutu.png" , changeTime = 5000},
            {image = "../kuvat/kaytava.png", changeTime = 5000},
            {image = "../kuvat/kirjeputoaa.png", changeTime = 1000}
        }
    },

    act1 = {
        frames = {
            {image = "../kuvat/tyopaikka.png", changeTime = 5000},
            {image = "../kuvat/npctervehtii.png", changeTime = 5000}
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
            {character = "Player", text = "Wha-at? Woah that is so beautiful"},
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "This flower will awaken your sleeping skills. Will you eat it?"}
        },

        choices = {"Yes", "No"}
    },

    act3 = {
        dialogue = {
            {character = "Sarah", image = "../kuvat/hahmo.png", text = "Which cultist is the most important?"}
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
            {image = "../kuvat/loppu.png", changeTime = 5000}
        }
    },

    badEnding = {
        frames = {
            {image = "../kuvat/suru.png", changeTime = 5000},
            {image = "../kuvat/uhraus.png", changeTime = 5000},
            {image = "../kuvat/peittyy.png", changeTime = 5000},
            {image = "../kuvat/kasvivaltaa.png", changeTime = 5000},
            {image = "../kuvat/pahaloppu1.png", changeTime = 5000}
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

    -- Ajastetaan seuraavan kuvan nayttaminen
    frameTimer = timer.performWithDelay(
        frames[index].changeTime,

        function()
            frameTimer = nil
            playFrames(frames, index + 1, onComplete)
        end
    )

end

-- Nayttaa valinnat
local function showChoices(choices)

	local chosen = false
	
	local choice1 = display.newText(
		choices[1],
		display.contentCenterX - 100,
		display.contentHeight - 55,
		native.systemFontBold,
		28
	)

	local choice2 = display.newText(
		choices[2],
		display.contentCenterX + 100,
		display.contentHeight - 55,
		native.systemFontBold,
		28
	)

	choice1:addEventListener("tap", function()
		chosen = true
		choice1:removeSelf()
		choice2:removeSelf()

		ateFlower = true
		score = score + 1

		--Act3 starts here, for testing show ending now
		transitionTo(startEnding)
	end)

	choice2:addEventListener("tap", function()
		chosen = true
		choice1:removeSelf()
		choice2:removeSelf()

		ateFlower = false
		score = score - 1

		--Act3 starts here, for testing show ending now
		transitionTo(startEnding)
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
		display.contentCenterX - 150,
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

		portrait.x = display.contentCenterX - 230
		portrait.y = display.contentHeight - 125
	end

	local text = display.newText(
		dialogue[index].text,
		display.contentCenterX + 50,
		display.contentHeight - 100,
		native.systemFont,
		22
	)

	if showChoice and index == #dialogue then
        showChoices(showChoice)
    else
		box:addEventListener("tap", function()
			name:removeSelf()
			text:removeSelf()

			if portrait then
				portrait:removeSelf()
			end

			box:removeSelf()

			showDialogue(dialogue, index + 1, onComplete, showChoice)
		end)
	end
end

-- Lataa ääniefekti
local clickSound = audio.loadSound(
    system.pathForFile("../aanet/allekirjoitus.mp3", system.ResourceDirectory)
)
-- Nayttaa sopimuksen
local function showContract()

    local contract = display.newImageRect(
        "../kuvat/kirje1.png",
        500,
        600
    )

    contract.x = display.contentCenterX
    contract.y = display.contentCenterY

    -- Luo napin
    local signButton = display.newRect(
        display.contentCenterX,
        display.contentCenterY + 200,
        180,
        60
    )

    signButton:setFillColor(0, 0, 0, 1)

    -- Listener
    signButton:addEventListener("tap", function()

        -- Soittaa ääniefektin napin painalluksesta
        audio.play(clickSound)

        -- Poista nappi ja alkuperainen kuva
        contract:removeSelf()
        signButton:removeSelf()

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

-- Kultistin valinta
function chooseCultist(selectedCultist)

    if selectedCultist == correctCultist then

        print("Oikea kultisti!")
        score = score + 1

    else

        print("Vaara kultisti!")
		score = score -1

    end

	startEnding()

end

--Tarina
local function startIntro()
	clearScreen()
	playFrames(acts.intro.frames, 1, function() 
		showLetter()
	end)
end

function startAct1()
	clearScreen()
	playFrames(acts.act1.frames, 1, function()
		showDialogue(acts.act1.dialogue, 1, function()
		transitionTo(startAct2)
		end)
	end)
end

function startAct2()
	clearScreen()
	showDialogue(acts.act2.dialogue, 1, function()
		playFrames(acts.act2.frames, 1, function()
			showDialogue(acts.act2.dialogue2, 1, nil, acts.act2.choices)
		end)
	end)
end

function startAct3()
	--Tahan act 3 samalla tyylilla
end

--Loppukohtaus pisteiden perusteella
function startEnding()
	if score >= 1 then
		transitionTo(function()
			playFrames(acts.goodEnding.frames, 1)
		end)
	else
		transitionTo(function()
			playFrames(acts.badEnding.frames, 1)
		end)
	end
end

--Aloittaa pelin
startIntro()

