local a,b,c,d,e,f,g,h,i,j,k,l,m,n=pcall,xpcall,game,workspace,typeof,Color3.fromRGB,Color3.new,rawget,rawset,setthreadidentity,getthreadidentity,task.spawn,Instance.new,'Callback'
if not c:IsLoaded()then repeat task.wait()until c:IsLoaded()end
do
	local function o(p)return'Your executor is not supported. Missing '..p end
	assert(e(debug)=='table',o'debug library')
	assert(e(debug.getupvalue)=='function',o'debug.getupvalue')
	assert(e(debug.getconstants)=='function',o'debug.getconstants')
	assert(e(debug.setconstant)=='function',o'debug.setconstant')
	assert(e(debug.setupvalue)=='function',o'debug.setupvalue')
	assert(e(hookfunction)=='function',o'hookfunction')
	assert(e(hookmetamethod)=='function',o'hookmetamethod')
	assert(e(j)=='function',o'setthreadidentity')
	assert(e(k)=='function',o'getthreadidentity')
	assert(e(gethui)=='function',o'gethui')
end

local o,p,q=false,#debug.traceback():split'\n'>2,setmetatable({},{
	__index=function(q,r)return getgenv()[r]end,
	__newindex=function(q,r,s)getgenv()[r]=s end
})
q.MainGame=c.CreatorType==Enum.CreatorType.Group and c.CreatorId==33548380
q.PatchedFeatureWarning=not MainGame and[[<b><font color="rgb(212, 10, 10)">THIS FEATURE WAS PATCHED BY FORSAKEN DEVS, ONLY NOW AVAILABLE IN FAN-GAMES</font></b>
]]or''

local r,s,t,u,v,w,x=function()end,warn,print,{},q.__PRINT_BE or m'BindableEvent',q.__WARN_BE or m'BindableEvent',c:GetService'Players'
local y=x.LocalPlayer
local function z(...)
	local A,B={...},{}
	for C,D in pairs(A)do B[#B+1]=tostring(D)end
	A=B
	if not p then s('[Catsaken]',...)end
	local C={kind='warn',text=table.concat(A,' '),time=os.date'%X'}
	u[#u+1]=C
	w:Fire(C)
end
local function A(...)
	local B,C={...},{}
	for D,E in pairs(B)do C[#C+1]=tostring(E)end
	B=C
	if not p then t('[Catsaken]',...)end
	local D={kind='print',text=table.concat(B,' '),time=os.date'%X'}
	u[#u+1]=D
	v:Fire(D)
end
A(q.MainGame and'Main game'or'unofficial')
A('IsTesting =',o)
A('IsRelease =',p)
function GetService(B)return c:GetService(B)end

if not o then
	if gethui():FindFirstChild'CatLoadGui'then return z'the script is loading, stop executing ...'end
	do
		local B=m'ScreenGui'
		B.Name='CatLoadGui'
		B.ResetOnSpawn=false
		B.IgnoreGuiInset=true
		B.Parent=gethui()
		local C=m'TextLabel'
		C.BackgroundTransparency=1
		C.AnchorPoint=Vector2.new(0.5,0)
		C.Position=UDim2.new(0.5,0,0,0)
		C.Size=UDim2.new(1,0,0,20)
		C.AutomaticSize=Enum.AutomaticSize.X
		C.Font=Enum.Font.Gotham
		C.TextColor3=g(1,1,1)
		C.TextStrokeColor3=g(0,0,0)
		C.TextStrokeTransparency=0
		C.TextScaled=true
		C.Visible=true
		C.Parent=B
		C.Text=[[Catsaken is loading. Be patient as this can freeze your screen for up to 10 seconds.]]
	end
end

if not d:GetAttribute'ClientLoaded'and not y:GetAttribute'Loaded'then
	z'Catsaken is waiting for Forsaken to load'
	GetService'StarterGui':SetCore('SendNotification',{Title='Catsaken',Text='Waiting for Forsaken to load',Duration=10,Button1='ok'})
	repeat wait()until d:GetAttribute'ClientLoaded'or y:GetAttribute'Loaded'
end

local function B(C)return setmetatable(C or{},{__mode='k'})end
local C={}
local function D(E,F,G)
	if G==nil then G=F F='Connect'end
	local H=E[F](E,G)
	C[#C+1]=H
	return H
end

q.__SCRIPT=function()
	if q.catsakenexecuted and not o then
		q.Library:Notify{Title='Catsaken',Description='Already loaded, Reloading script...',Time=5}
		return q.CATSAKEN_UNLOAD(),q.__SCRIPT()
	end
	local E=tick()
	_G.GUI_POPOUTS=true
	_G.CATVERSION='V5'
	_G.FunnyEmotesInHome=true
	_G.WINDOW_ANIMATIONS={ToggleWindow=false,TabSwitch=true,Groupbox=true,Dropdown=true,KeyPicker=true}
	local F='Catsaken'
	q.catsakenexecuted=true

	local G=m'ScreenGui'
	G.Parent=gethui()
	G.ResetOnSpawn=false
	G.DisplayOrder=-1E5
	G.Name='LabelEspGui'

	local H=m'ScreenGui'
	H.Parent=gethui()
	H.ResetOnSpawn=false
	H.DisplayOrder=G.DisplayOrder-1
	H.Name='PlayerEspGui'

	local I,J={},hookfunction
	local K=newcclosure(function(K,L)
		if not K then return z'hookfunction: missing function argument'end
		b(function()A('[Hooks] Replacing',debug.info(K,'s')..'/'..tostring(debug.info(K,'n')))end,function()A'[Hooks] print failed (hookfunction)'end)
		I[K]=L
		return J(K,L)
	end)
	local L,M=K,restorefunction
	local N=newcclosure(function(N)
		b(function()A('[Hooks] Restoring',debug.info(N,'s')..'/'..tostring(debug.info(N,'n')))end,function()A'[Hooks] print failed (restorefunction)'end)
		I[N]=nil
		return M(N)
	end)
	local O,P=N,require
	local function Q(...)
		local R={a(function(...)return P(...)end,...)}
		if not R[1]then return z('[Fatal] Require error!',R[2])end
		return select(2,unpack(R))
	end

	local R,S,T,U,V,W,X,Y,Z,_,aa,ab,ac,ad,ae,af,ag,ah,ai=false,debug.getupvalue,debug.setupvalue,GetService'LogService',GetService'ContentProvider',GetService'Lighting',GetService'RunService',GetService'HttpService',GetService'ReplicatedStorage',GetService'Stats',GetService'TweenService',GetService'VirtualInputManager',GetService'GuiService',GetService'UserInputService',GetService'PathfindingService',GetService'ContextActionService',GetService'TextChatService',GetService'ProximityPromptService',y.Name
	local aj,ak=ai,y:WaitForChild'PlayerGui'
	local function al(am)
		return Z:QueryDescendants(string.format([=[> ModuleScript[Name="%s"], > :not(#RelicsXYZ) >> ModuleScript[Name="%s"]]=],am,am))[1]
	end

	local am,an,ao,ap,aq=d:WaitForChild('Map',math.huge):WaitForChild('Ingame',math.huge),Z.Assets,Z.Systems.Player,Z.Systems.Character,al'Network'
	local ar,as,at,au,av,aw,ax=an.Skins.Killers,an.Killers,an.Skins.Survivors,an.Survivors,ao.Game,y.PlayerScripts.PlayerModule,Q(ap.Game.Sprinting)
	local ay,az,aA,aB,aC,aD,aE,aF,aG=Q(av.SmoothShiftLock),Q(av.CharacterReplication),Q(ao.Miscellaneous.GetPlayerMousePosition).GetMousePos,Q(ao.UI.SidebarHandler),Q(al'LobbyThemeClient'),Q(aw):GetControls(),Q(aw.ControlModule),av:FindFirstChild'Minigames',Z:FindFirstChild'Modules'and Z.Modules:FindFirstChild'Minigames'
	local aH,aI,aJ,aK,aL,aM,aN,aO,aP,aQ,aR,aS,aT,aU,aV,aW=aF and Q(aF.FlowClientMinigame.FlowInput),aF and Q(aF.ConnectClientMinigame.ConnectInput),aF and Q(aF.GearClientMinigame.GearInput),aF and Q(aF.GearClientMinigame),aF and Q(aF.LockClientMinigame),aG and Q(aG.FlowBoard),aG and Q(aG.ConnectBoard),aG and Q(aG.LockBoard),Q(al'Device'),Q(al'PlayerList'),Q(al'Util'),Q(al'TableUtil'or al'TableUtils'),Q(al'Ragdolls'),Q(al'Actors'),Q(al'PredictProjectile'),Q(al'ProjectileReplication')

	local function aX(aY)
		local aZ=as:FindFirstChild(aY)or au:FindFirstChild(aY)
		if aZ then
			if aZ:FindFirstChild'Config'then return Q(aZ.Config)else z(aY,'does not have a config')end
		else z(aY,'isnt a character')end
	end

	local aY,aZ,a_,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,ba=aX'Veeronica',aX'Guest1337',aX'Shedletsky',aX'JaneDoe',aX'Taph',aX'Dusekkar',aX'Noli',aX'Nosferatu',aX'Sixer',aX'Stalker',aX'c00lkidd',aX'Azure',a(function()return Q(as.Azure.Config.cl_WorkaroundModules.cl_ConstructQTE)end)
	local bb=Q(as.JohnDoe.Config)
	if e(ba)~='table'then ba=nil end

	local bf,bh={GearServerMinigame='Gears',ConnectServerMinigame='Dots Connect',FlowServerMinigame='Flow Game',LockServerMinigame='Lockpick'},Z:QueryDescendants'Folder#StatusEffects'[1]
	local bi,bj,bl,bn=bh and Q(bh:FindFirstChild'SurvivorExclusive'and bh.SurvivorExclusive:FindFirstChild'Subspaced'),bh and Q(bh:FindFirstChild'KillerExclusive'and bh.KillerExclusive:FindFirstChild'Glitched'),bh and Q(bh:FindFirstChild'EventExclusive'and bh.EventExclusive:FindFirstChild'IcyFeet'),bh and Q(bh:FindFirstChild'Blindness')
	local bu=y.PlayerGui.TemporaryUI
	local bv,bw,bx,by=bu:QueryDescendants'ImageLabel#PlayerInfo'[1],ak.MainUI,d.CurrentCamera,d.Players
	local bz,bA,bB,bC,bD,bE,bF,bG,bH,bI,bJ=by.Survivors,by.Killers,by.Spectating,_G.RealDevice or y:GetAttribute'Device',task.wait,GetService'CoreGui',ad.TouchEnabled==true and ad.KeyboardEnabled==false,'rbxassetid://116433898437270','rbxassetid://81503280733693',ak:WaitForChild'RoundTimer':WaitForChild'Main',y.Character
	local bK,bL=bJ and bJ:FindFirstChild'HumanoidRootPart',bJ and bJ:FindFirstChild'Humanoid'
	if not(bJ and bK and bL)then
		repeat bJ=y.Character bK=bJ and bJ:FindFirstChild'HumanoidRootPart'bL=bJ and bJ:FindFirstChild'Humanoid'bD()until bJ and bK and bL
	end

	local bM,bN=(m'BindableEvent')
	D(y.CharacterAdded,function(bO)
		if bN then bN=task.cancel(bN)end
		bN=task.spawn(function()
			repeat bD()until bO.Parent~=d
			bK=bO:WaitForChild('HumanoidRootPart',15)
			bL=bO:WaitForChild('Humanoid',15)
			bJ=bO
			if not bK or not bL then z'timeout err on char added'end
			bM:Fire(bO)
		end)
	end)

	local bO=Q(aq)
	_G.RealDevice=bC
	if _G.GUI_POPOUTS~=true then _G.GUI_POPOUTS=not bF end
	if q.CATSAKEN_SBS then aB=q.CATSAKEN_SBS end
	L(U.GetLogHistory,newcclosure(function()return{}end))

	if not q.DebugRejoinFunc67 then
		q.DebugRejoinFunc67=ad.InputBegan:Connect(function(bP,bQ)
			if bQ then return end
			if bP.KeyCode==Enum.KeyCode.Backspace then
				if ad:IsKeyDown(Enum.KeyCode.Delete)and ad:IsKeyDown(Enum.KeyCode.KeypadMultiply)then
					GetService'TeleportService':Teleport(c.PlaceId,y,GetService'TeleportService':GetLocalPlayerTeleportData())
				end
			end
		end)
	end

	local function bP(bQ,bR)
		local bS=OverlapParams.new()
		bS.FilterType=Enum.RaycastFilterType.Include
		bS.FilterDescendantsInstances={bR}
		for bT,bU in d:GetPartsInPart(bQ,bS)do
			if bU==bR then return true end
			z'something is very wrong here'
		end
		return false
	end

	local function bQ(bR,bS)
		local bT,bU=bS:FindFirstChild'QueryHitbox',RaycastParams.new()
		bU.FilterType=Enum.RaycastFilterType.Exclude
		bU.FilterDescendantsInstances={d.Players,bS}
		bU.CollisionGroup=bS.PrimaryPart.CollisionGroup
		local bV=d:Raycast(bR.QueryHitbox.Position,bS.QueryHitbox.Position-bR.QueryHitbox.Position,bU)
		if bV and bV.Instance then return false end
		return true
	end

	local bR do
		local bS=0
		bR=function(bT,bU)
			bS=bS+1
			local bV=bS
			A('[Http #'..bV..']:',bT)
			local bW,bX=(tick())
			l(function()
				local bY,bZ=a(function()return http.request{Url=bT,Method='GET',Headers={['content-type']='application/json'}}.Body end)
				if not(bY and type(bZ)=='string')then
					local b_,b0=a(request,{Url=bT,Method='GET'})
					if b_ and type(b0)=='table'and type(b0.Body)=='string'and#b0.Body>0 then bY,bZ=true,b0.Body end
				end
				if not(bY and type(bZ)=='string')then
					if not p then z('link that failed:',bT)end
					GetService'StarterGui':SetCore('SendNotification',{Title='Catsaken',Text=[[errored when requesting! script may break, try reload
THIS IS NOT THE SCRIPTS FAULT]],Duration=15})
				else bX=bZ end
			end)
			repeat
				if tick()-bW>=10 then
					if not p then z('link that failed:',bT)end
					return bU and bR(bT,bU)or nil
				end
				bD()
			until bX or unloaded
			A('[Http #'..bV..']: Took',string.format('%.2fs',tick()-bW))
			return bX
		end
	end

	local function bS(bT)
		a(QUITLOADING)
		a(function()gethui().CatLoadGui:Destroy()end)
		GetService'StarterGui':SetCore('SendNotification',{Title='Error',Text=(tostring(bT))..'\ntry reloading the script',Duration=10,Button1='ok'})
	end

	if not isfolder'NewCatsaken'then z'creating catsaken folder'makefolder'NewCatsaken'end
	if not isfile'NewCatsaken/catsaken_v5.png'then writefile('NewCatsaken/catsaken_v5.png',bR[[https://github.com/aibabylaugh/catsaken/raw/main/depress2.webp]])end
	if not isfile'NewCatsaken/paw.png'then writefile('NewCatsaken/paw.png',bR[[https://github.com/jeevacation780/cartshaken/raw/main/paw-ultra-reduced.png]])end

	local bV,bU={}
	function bV.Elevate(bW,...)
		local bX=k()
		j(8)
		local bY=table.pack(a(bW,...))
		j(bX)
		if not bY[1]then error(bY[2],0)end
		return table.unpack(bY,2,bY.n)
	end
	function bV.Call(bW,bX,...)return bV.Elevate(bW[bX],bW,...)end

	do
		local bW,bX,bY,bZ,b_=tick(),[[https://raw.githubusercontent.com/aibabylaugh/catsaken/main/backups/]],'NewCatsaken/LuaScriptCache','953ae1f','--[[e4f20759f64298d549cd4874ad1a91c3]]'
		if not isfolder(bY)then makefolder(bY)end
		local function b0(b1,b2)
			local b3=('%s/%sCache_%s.lua'):format(bY,b1,bZ)
			if isfile(b3)then A(b1..' is cached. Using file instead of HTTP')return readfile(b3)end
			local b4=bR(bX..b2)
			if b4 then writefile(b3,b4)end
			return b4
		end
		local b1=b0('Obsidian','Library.lua')
		if b1 and e(b1)=='string'and b1:sub(1,#b_)==b_ then bU=bV.Elevate(function()return loadstring(b1)()end)else R=true return bS'External module(4) failed to load'end
		local b2=b0('SaveManager','SaveManager.lua')
		if b2 and e(b2)=='string'and b2:sub(1,#b_)==b_ then bV.SaveManager=loadstring(b2)()else R=true return bS'External module(8) failed to load'end
		local b3=b0('ThemeManager','ThemeManager.lua')
		if b3 and e(b3)=='string'and b3:sub(1,#b_)==b_ then bV.ThemeManager=loadstring(b3)()else R=true return bS'External module(7) failed to load'end
		A(('GUI library step done in %.1fs'):format(tick()-bW))
	end

	q.Library=bU
	bU.ForceCheckbox=true
	local bW=true
	local function bX(bY,...)
		if bW and bY then
			local bZ=table.pack(...)
			l(function()
				local b_,b0=a(bY,table.unpack(bZ,1,bZ.n))
				if not b_ then z('[Catsaken] callback error while initializing:',b0)end
				if bV and bV.TriggerSave then bV.TriggerSave()end
			end)
		end
	end
	function bV.SliderRounding(bY)
		local bZ=tostring(bY)
		local b_=bZ:match'e%-(%d+)$'
		if b_ then return tonumber(b_)end
		local b0=bZ:match'%.(%d+)'
		return b0 and#b0 or 0
	end

	bV.Bind={}
	function bV.Bind.Toggle(bY,bZ)local b_=bZ.Callback bZ.Callback=function(...)if b_ then b_(...)end if bV.TriggerSave then bV.TriggerSave()end end bX(b_,bZ.Default)return bZ end
	function bV.Bind.Slider(bY,bZ)local b_=bZ.Callback bZ.Callback=function(...)if b_ then b_(...)end if bV.TriggerSave then bV.TriggerSave()end end bX(b_,bZ.Default)return bZ end
	function bV.Bind.Input(bY,bZ)local b_=bZ.Callback bX(b_,bZ.Default)if bZ.Default~=nil and type(bZ.Default)~='string'then bZ.Default=tostring(bZ.Default)end bZ.Callback=function(...)if b_ then b_(...)end if bV.TriggerSave then bV.TriggerSave()end end return bZ end
	function bV.Bind.Dropdown(bY,bZ)
		local b_,b0,b1,b2=bZ.Default or{},bZ.Multi==true,bZ.Values,{}
		for b3,b4 in ipairs(b_)do if table.find(b1,b4)then b2[#b2+1]=b4 end end
		if b0 then bZ.Default=b2 else bZ.Default=b2[1]if b2[1]==nil then bZ.AllowNull=true end end
		local b3=bZ.Callback
		bZ.Callback=function(b4)
			local b5={}
			if b0 then if type(b4)=='table'then for b6,b7 in ipairs(b1)do if b4[b7]then b5[#b5+1]=b7 end end end
			elseif b4~=nil then b5[1]=b4 end
			if b3 then b3(b5)end
			if bV.TriggerSave then bV.TriggerSave()end
			return
		end
		bX(b3,b_,true)
		return bZ
	end
	function bV.Bind.Color(bY,bZ)local b_=bZ.Callback bZ.Callback=function(...)if b_ then b_(...)end if bV.TriggerSave then bV.TriggerSave()end end bX(b_,bZ.Default)return bZ end
	function bV.Bind.Key(bY,bZ)local b_=bZ.ChangedCallback bZ.ChangedCallback=function(...)if b_ then b_(...)end if bV.TriggerSave then bV.TriggerSave()end end return bZ end

	local bY,bZ,b_,b0,b1,b2,b3=bV.Bind.Toggle,bV.Bind.Slider,bV.Bind.Dropdown,bV.Bind.Key,bV.Bind.Input,bV.Bind.Color,bV.SliderRounding
	bV.FakeKinds={
		AzureEspColor='color',BuildermanEspColor='color',ClientDeviceSpooferValue='dropdown',CloneEspColor='color',
		EntityEspColor='color',GearsEspColor='color',GeneratorEspColor='color',HealthBarStyle='dropdown',
		ItemEspColor='color',JaneDoeQuestEspColor='color',JohnDoeEspColor='color',KillerEspColor='color',
		ServerDeviceSpooferValue='dropdown',SurvivorEspColor='color',TaphEspColor='color',VeeronicaEspColor='color',
		VisualizerInColor='color',VisualizerOutColor='color',AutoBlockAims='multi',AutoBlockMethod='dropdown'
	}
	local function b4(b5)return{Value=b5,Fake=true,SetValue=r,SetValues=r,SetText=r}end
	bV.Toggles=setmetatable({},{__index=function(b5,b6)local b7=bU.Toggles[b6]if b7~=nil then return b7 end return b4(false)end})
	bV.Options=setmetatable({},{__index=function(b5,b6)local b7=bU.Options[b6]if b7~=nil then return b7 end local b8=bV.FakeKinds[b6]if b8=='color'then return b4(f(0,0,0))elseif b8=='multi'then return b4{}elseif b8=='dropdown'then return b4(nil)end return b4(false)end})

	local b5,b6,b7,b8=bV.Toggles,bV.Options,{},{}
	function bV.Notify(b9)
		local ca,cb=b9.Content or'',b9.Duration or 5
		if b7[ca]then return end
		if not b9.NoQueue then b7[ca]=true end
		task.delay(cb,function()b7[ca]=nil end)
		local cc=bV.Elevate(function()return bU:Notify{Title=b9.Title or'',Description=ca,Time=cb,Icon=b9.Image}end)
		if cc then b8[cc]=true task.delay(cb+1,function()b8[cc]=nil end)end
		return{Close=function()if cc then b8[cc]=nil bV.Call(cc,'Destroy')end end}
	end

	local b9,ca=bV.ThemeManager,bV.SaveManager
	local CUSTOM_CONFIG_FOLDER='CatsakenCustom_NG'
	b9:SetLibrary(bU)
	b9:SetFolder(CUSTOM_CONFIG_FOLDER)
	b9:SetDefaultTheme{FontColor='eeffff',MainColor='191919',AccentColor='82aaff',BackgroundColor='0f0f0f',OutlineColor='262626',BackgroundImage=''}

	local cb,cc,cd,ce,cf=p and r or loadstring(bR[[https://raw.githubusercontent.com/78n/DataToCode/refs/heads/main/main.lua]])().print,false,false,false
	do
		local cg=tick()
		l(function()
			b(function()
				local ch={}
				function ch.new()
					local ci,cj=bV.Elevate(function()return bU:CreateLoading{Title='Catsaken',TotalSteps=3,Icon=getcustomasset'NewCatsaken/paw.png'}end),{_done=false}
					function cj.setProgress(self,ck,cl)if self._done then return end bV.Call(ci,'SetCurrentStep',ck)if cl then bV.Call(ci,'SetDescription',cl)end end
					function cj.setStatus(self,ck)if self._done then return end bV.Call(ci,'SetDescription',ck)end
					function cj.finished(self)if self._done then return end self._done=true bV.Call(ci,'SetCurrentStep',100)bD(0.25)bV.Call(ci,'Continue')end
					function cj.destroy(self)self._done=true bV.Call(ci,'Destroy')end
					return cj
				end
				local ci=ch.new()
				function QUITLOADING()ci:destroy()q.catsakenexecuted=false end
				function CHANGELOADSTATE(cj)ci:setStatus(cj)end
				A'[status] Preparing Translations'
				ci:setStatus'Preparing Translations'
				cf=bR([[https://raw.githubusercontent.com/aibabylaugh/catsaken/refs/heads/main/transgenders.lua]],true)
				if cf then cf=loadstring(cf)()else R=true return bS'External module(5) failed to load'end
				ci:setProgress(1)
				A(('Translations step done in %.2fs'):format(tick()-cg))
				cd=true
				A'[status] Initiating'
				local cj=tick()
				repeat if q.LOADING_ERROR then return end CHANGELOADSTATE(string.format('Initiating (%.1fs)',tick()-cj))bD()until cc
				a(function()gethui().CatLoadGui:Destroy()end)
				ci:setProgress(2)
				repeat bD()until ce
				ci:finished()
			end,function(ch)z('Load error:\n',ch,'- this should NOT happen.')bS'loader errored - this should NOT happen.'end)
		end)
		repeat bD()until cd
		if not q.catsakenexecuted then Unload()error'Exiting'end
	end

	return b(function()
		j(8)
		local cg=bU:CreateWindow{
			Title=`{F}`,Icon=getcustomasset'NewCatsaken/paw.png',ToggleKeybind=Enum.KeyCode.F4,NotifySide='Right',
			ShowCustomCursor=false,Center=true,AutoShow=false,Size=UDim2.fromOffset(810,520),
			Animations=_G.WINDOW_ANIMATIONS or{ToggleWindow=true,TabSwitch=true,Groupbox=true,Dropdown=true,KeyPicker=true},
			TabTransitionTime=0.12,TabSwipeOffset=26,TabSwipeFrom='bottom',
			TabButtonsStyle={Gap=0,Padding=3,CornerRadius=0,Indicator=true,IndicatorWidth=1,IndicatorHeight=26},
			OnTopOfCoreBlur=true,EnableSidebarResize=true,ShowCustomCursor=true,UnlockMouseWhileOpen=true
		}
		cg:SetSidebarWidth(210)
		if bF then cg:SetCompact(true)end
		_G.CATSAKENX=cg
		_G.globaluilibrary=bU.ScreenGui
		A('Library.ScreenGui:',_G.globaluilibrary,cg.ScreenGui)

		local ch,ci={},{}
		local function cj(ck,cl)
			local cm=Q(ck)
			if(not cm.Animations)then return end
			local cn,co=cm.Animations,cl:split'/'
			if#co>1 then cn=cn[co[1]]cl=co[2]if not cn then return end end
			if(not cn[cl])then return end
			return cn[cl]
		end
		local function ck(cl,cm)
			local cn=Q(cl)
			if(not cn.Sounds)then return end
			local co,cp=cn.Sounds,cm:split'/'
			if#cp>1 then co=co[cp[1]]cm=cp[2]if not co then return end end
			if(not co[cm])then return end
			return co[cm]
		end

		local cl=y.LocaleId
		local function cm(cn,co,cp)
			cp=cp and(function()local cq=cf.Descriptions[cn]or{['en-us']=cn}return cq[cl]or cq['en-us']end)()or nil
			cn=(function()local cq=cf.Tabs[cn]or{['en-us']=cn}return cq[cl]or cq['en-us']end)()
			j(8)
			return cg:AddTab(cn,co,cp)
		end
		local function cn(co)
			local cp=cf[co]or{['en-us']='unknown-translation'}
			return cp[cl]or cp['en-us']
		end
		q.ScaryErrorText=cn'ScaryError'
		local function co(cp,...)
			local cq=...
			cq.Name=(function()local cr=cf.Sections[cq.Name]or{['en-us']=cq.Name}return cr[cl]or cr['en-us']end)(cq.Name)
			if cq.Popout==nil then cq.Popout=_G.GUI_POPOUTS end
			return cp:AddGroupbox(...)
		end
		local function cp(cq,...)
			local cr=...
			if cr.Popout==nil then cr.Popout=_G.GUI_POPOUTS end
			local cs=cq:AddTabbox(...)
			local ct=cs.AddTab
			cs.AddTab=function(cu,cv)
				cv=(function()local cw=cf.Sections[cv]or{['en-us']=cv}return cw[cl]or cw['en-us']end)()
				return ct(cu,cv)
			end
			return cs
		end

		local cq=cm('Home','house','just stuff')
		local function cr(cs)
			local prevPaused=bV.AutosavePaused
			bV.AutosavePaused=true
			for ct,cu in pairs(bU.Toggles)do
				a(function()if cu.Value then bV.Call(cu,'SetValue',false)end end)
			end
			task.defer(function()bV.AutosavePaused=prevPaused end)
		end

		do
			local cs={{86400,'day'},{3600,'hour'},{60,'minute'},{1,'second'}}
			local function ct(cu)
				for cv,cw in ipairs(cs)do
					if cu>=cw[1]then local cx=math.floor(cu/cw[1])return cx..' '..cw[2]..(cx~=1 and's'or'')end
				end
				return'0 seconds'
			end
			local cu=`Welcome to catsaken, NAME`
			if isfile'NewCatsaken/NotFirstTime'then
				local cv=tonumber(readfile'NewCatsaken/LastUse.txt')
				if cv then cu=`Welcome back, NAME\n{isfile'NewCatsaken/LastUse.txt'and`You used this script {ct(os.time()-cv)} ago`}`else writefile('NewCatsaken/NotFirstTime','')end
			else writefile('NewCatsaken/NotFirstTime','')end
			writefile('NewCatsaken/LastUse.txt',tostring(os.time()))
			ch.Welcome=co(cq,{Side='Left',Name='Home'})
			q.WelcomeText=cu
			q.WelcomeLabel=ch.Welcome:AddLabel{Text=cu,DoesWrap=true}

			b(function()
				if _G.FunnyEmotesInHome then
					local function cv(cw)
						cw.Archivable=true
						local cx=cw:Clone()
						for cy,cz in ipairs(cx:GetDescendants())do
							if cz:IsA'Sound'or cz:IsA'BaseScript'or cz:IsA'Tool'or cz.Name=='QueryHitbox'or cz.Name=='CollisionHitbox'then cz:Destroy()end
						end
						cx:MoveTo(Vector3.new(0,0,0))
						local cy=cx:FindFirstChild'HumanoidRootPart'
						if cy then cy.Anchored=true end
						local cz=m'WorldModel'
						cx.Parent=cz
						return cz
					end
					local cx,cy,cz,cw=('%s %s\n'):format(_G.CATVERSION,utf8.char(0x1f7e2)),{},{}
					for cA,cB in ipairs{'Kawaii','Griddy','HakariDance','Number','Poisoned','SubjectThree','Unemployment','Sturdy','Carried','PoPpiPo'}do
						local cC,cD=[[does not exist, this is due to forsaken possibly removing it and the catsaken developer should fix it]],an.Emotes:FindFirstChild(cB)
						if cD then
							local cE=Q(cD)
							local cF=cE.AssetID
							if cF then cy[#cy+1]=cF cz[#cy]=cE.DisplayName else z('the ID for',cB,cC)end
						else z('the emote',cB,cC)end
					end
					local cA=0
					local function cB()
						cA+=1
						local cC=cA
						l(function()
							bD()
							local cD
							for cE,cF in ipairs(_G.globaluilibrary:GetDescendants())do if cF:IsA'ViewportFrame'then cD=cF break end end
							if not cD or not cD.WorldModel then return end
							local cE=cD.WorldModel:FindFirstChildOfClass'Model'
							if not cE then return end
							local cF,cG=cD.CurrentCamera,cE:FindFirstChild'Torso'or cE:FindFirstChild'UpperTorso'
							if cF and cG then cF.CFrame=CFrame.new(cG.Position+cG.CFrame.LookVector*5.5+Vector3.new(0,0.5,0),cG.Position+Vector3.new(0,0.2,0))end
							local cH=cE:FindFirstChildOfClass'Humanoid'
							if not cH then return end
							local cI,cJ,cK,cL=cH:FindFirstChildOfClass'Animator'or m('Animator',cH)
							local function cM()
								if cL then local cN=table.find(C,cL)if cN then table.remove(C,cN)end cL=cL:Disconnect()end
								bD(0.5)
								if cC~=cA then return end
								if cK then a(function()cK:Stop()end)end
								local cN
								repeat cN=math.random(1,#cy)until cN~=cJ or#cy==1
								cJ=cN
								cw:SetText(cx..'playing emote: "'..tostring(cz[cN])..'"')
								local cO=m'Animation'
								cO.AnimationId=cy[cN]
								cK=cI:LoadAnimation(cO)
								cK.Looped=false
								cK:Play()
								cL=cK.Stopped:Once(function()if cC==cA then cM()end end)
							end
							cM()
						end)
					end
					local function cC(cD)
						local cE,cF=a(function()local cE=x:GetHumanoidDescriptionFromUserId(y.UserId)return x:CreateHumanoidModelFromDescription(cE,Enum.HumanoidRigType.R6)end)
						if not cE then z('Failed to import char: '..tostring(cF))return nil end
						local cG=cF
						cG.Name=ai..'_Avatar'
						cG.Parent=d
						q.__VpChar=cG
						return cG
					end
					ch.Welcome:AddViewport('AnimationViewport',{Object=cv(cC(bJ or y.CharacterAdded:Wait())),Camera=m'Camera',Interactive=true,AutoFocus=true,Height=200})
					cw=ch.Welcome:AddLabel{Text=cx..'playing emote: [none]',DoesWrap=true}
					cB()
				end
			end,function(cv)z('goofy ahh error',cv)end)

			ch.Contact=co(cq,{Side='Right',Name='Discord'})
			ch.Contact:AddLabel{Text=cn'DiscordWarning',DoesWrap=true}
			ch.ScriptHelp=co(cq,{Side='Right',Name='Script Help'})
			ch.ScriptHelp:AddLabel{Text=cn'Help1',DoesWrap=true}
			ch.ScriptHelp:AddLabel{Text=cn'Privacy',DoesWrap=true}
			local cv,cw={'Potassium','Delta','Madium','Real'},identifyexecutor()
			ch.ScriptHelp:AddLabel{Text=string.format('You are using %s (%s)',cw,table.find(cv,cw)and'Supported'or'Untested'),DoesWrap=true}
			ch.ScriptHelp:AddLabel{Text=cn'Autoload',DoesWrap=true}
			ch.ScriptHelp:AddLabel{Text=cn'TranslateInfo',DoesWrap=true}
			ch.Welcome:AddToggle('KeybindMenuOpen',{Default=true,Text='Keybind menu',[n]=function(cx)bU.KeybindFrame.Visible=cx end})
			ch.Welcome:AddButton{Text='Unload',Func=function()if not Unload then return z'bro ...'end Unload()end}:AddButton{Text='Reload',Func=function()if not Unload then return z'bro ...'end Unload()q.__SCRIPT()end,Tooltip='Unload and reloads the entire script functionality'}
		end

		if not MainGame then
			cq:UpdateWarningBox{Title='This is not an official game',Text=[[Many features are NOT going to work as expected or intended, or may not work AT ALL.]],IsNormal=false,Visible=true,LockSize=false}
		end

		local cs,ct,cu,cz,cA,cB,cG,cH,cJ=cm('Minigames','party-popper','automate generators and qte'),cm('ESP','scan-eye','see through walls'),cm('Stamina','footprints','manage sprinting/stamina'),cm('Autoblock','shield','guest, 007n7, john doe, slasher'),cm('Player','user','local tools'),cm('Utility','hammer','various game enhancements'),cm('Antis','ban','block client-sided effects'),cm('Miscallenous','dices','random features'),cm('Settings','settings')

		local cK=cg:AddCustomTab{Name='Console',Icon='terminal',Description='catsaken output',Tooltip='script print/warn logs (Advanced only)',Order=999}
		b9:ApplyToTab(cJ)

		do
			local cM=bU.Scheme or{}
			local cN,cO,cP=cM.FontColor or f(255,255,255),cM.MainColor or f(28,28,28),cM.OutlineColor or f(60,60,60)
			local cQ={print=cN,warn=f(255,200,70)}
			local function cS(cT)return(cT:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'):gsub('"','&quot;'):gsub("'",'&apos;'))end
			local cT=m'Frame'
			cT.Name='Toolbar'
			cT.BackgroundTransparency=1
			cT.Size=UDim2.new(1,0,0,26)
			cT.Parent=cK
			local cU=m'UIListLayout'
			cU.FillDirection=Enum.FillDirection.Horizontal
			cU.Padding=UDim.new(0,6)
			cU.VerticalAlignment=Enum.VerticalAlignment.Center
			cU.Parent=cT
			local function cV(cW,cX)
				local cY=m'TextButton'
				cY.AutoButtonColor=true
				cY.BackgroundColor3=cO
				cY.BorderSizePixel=0
				cY.Size=UDim2.new(0,cX,0,22)
				cY.Font=Enum.Font.RobotoMono
				cY.Text=cW
				cY.TextColor3=cN
				cY.TextSize=13
				cY.Parent=cT
				local cZ=m'UICorner'
				cZ.CornerRadius=UDim.new(0,4)
				cZ.Parent=cY
				local c_=m'UIStroke'
				c_.Color=cP
				c_.Parent=cY
				return cY
			end
			local cW,cX,cY=cV('Clear',60),cV('Copy all',80),m'ScrollingFrame'
			cY.Name='Output'
			cY.BackgroundColor3=cO
			cY.BackgroundTransparency=0.4
			cY.BorderSizePixel=0
			cY.Position=UDim2.new(0,0,0,30)
			cY.Size=UDim2.new(1,0,1,-30)
			cY.CanvasSize=UDim2.new()
			cY.AutomaticCanvasSize=Enum.AutomaticSize.Y
			cY.ScrollBarThickness=4
			cY.ScrollingDirection=Enum.ScrollingDirection.Y
			cY.Parent=cK
			local cZ=m'UICorner'
			cZ.CornerRadius=UDim.new(0,4)
			cZ.Parent=cY
			local c_=m'UIPadding'
			c_.PaddingLeft=UDim.new(0,6)
			c_.PaddingRight=UDim.new(0,6)
			c_.PaddingTop=UDim.new(0,4)
			c_.PaddingBottom=UDim.new(0,4)
			c_.Parent=cY
			local c0=m'UIListLayout'
			c0.SortOrder=Enum.SortOrder.LayoutOrder
			c0.Padding=UDim.new(0,1)
			c0.Parent=cY
			local c1,c2,c3={},{},0
			local function c4(c5)
				c3+=1
				local c6,c7,c8=cQ[c5.kind]or cN,`[{c5.time}] {c5.text}`,m'TextBox'
				c8.Name='Line'
				c8.LayoutOrder=c3
				c8.BackgroundTransparency=1
				c8.Size=UDim2.new(1,0,0,0)
				c8.AutomaticSize=Enum.AutomaticSize.Y
				c8.TextXAlignment=Enum.TextXAlignment.Left
				c8.TextYAlignment=Enum.TextYAlignment.Top
				c8.TextWrapped=true
				c8.RichText=true
				c8.TextEditable=false
				c8.ClearTextOnFocus=false
				c8.Font=Enum.Font.RobotoMono
				c8.TextSize=13
				c8.TextColor3=c6
				c8.Text=`<font transparency="0.45">[{c5.time}]</font> {cS(c5.text)}`
				c8.Parent=cY
				c1[#c1+1]={label=c8,raw=c7}
				if#c1>500 then local c9=table.remove(c1,1)c9.label:Destroy()end
			end
			local function c5()
				if#c2==0 then return end
				local c6=c2
				c2={}
				local c7=cY.CanvasPosition.Y>=cY.AbsoluteCanvasSize.Y-cY.AbsoluteWindowSize.Y-8
				for c8=math.max(1,#c6-500+1),#c6 do c4(c6[c8])end
				if c7 then task.defer(function()cY.CanvasPosition=Vector2.new(0,cY.AbsoluteCanvasSize.Y)end)end
			end
			local function c6(c7)c2[#c2+1]=c7 end
			function ClearConsole()
				u={}
				c2={}
				for c7,c8 in ipairs(c1)do c8.label:Destroy()end
				table.clear(c1)
			end
			D(cW.MouseButton1Click,ClearConsole)
			D(cX.MouseButton1Click,function()
				local c7={}
				for c8,c9 in ipairs(c1)do c7[c8]=c9.raw end
				local c8=a(setclipboard,table.concat(c7,'\n'))
				bV.Notify{Title='Console',Content=c8 and`Copied {#c7} lines`or'Could not copy',Duration=3}
			end)
			for c7,c8 in ipairs(u)do c6(c8)end
			c5()
			D(X.Heartbeat,c5)
			D(v.Event,c6)
			D(w.Event,c6)
		end

		local cM={indexes={},funcs={},intervals={},adding=0,removing=0}
		function cM.add(cN,cO,cP)
			assert(cN,'RenderStepped.add: missing name')
			assert(cO,'RenderStepped.add: missing func')
			A('[RenderStepped] adding',cN)
			local cQ=cM.adding
			if cQ>0 then repeat z'RenderStepped.add is already processing something'bD()until cQ==0 or R if R then cM.funcs={}end end
			cM.adding+=1
			local cR=#cM.funcs+1
			cM.indexes[cN]=cR
			if cP then
				local cS=0
				cM.funcs[cR]=function(cT,cU)if tick()-cS>=cP then cS=tick()cO(cT,cU)end end
			else cM.funcs[cR]=cO end
			cM.adding-=1
		end
		function cM.disconnect(cN)
			assert(cN,'RenderStepped.disconnect: missing name')
			local cO=cM.removing
			if cO>0 then repeat z'RenderStepped.disconnect is already processing something'bD()until cO==0 or R if R then cM.funcs={}end end
			cM.removing+=1
			local cP=cM.indexes[cN]
			if not cP then cM.removing-=1 return end
			A('[RenderStepped] removing',cN)
			cM.indexes[cN]=nil
			table.remove(cM.funcs,cP)
			cM.removing-=1
		end

		local cN,cO,cP,cQ={},{},{},{Animations={},Sounds={}}
		local function cR(cS,cT,cU,cV)
			if(cV=='Killer'and not as:FindFirstChild(cS))or(cV=='Survivor'and not au:FindFirstChild(cS))then return{},z('NewSearch:',cS,'doesnt exist')end
			local cW,cX=cQ[cU],{}
			for cY,cZ in cT do
				local c_,c0,c1,c2=cZ[1],cZ[2]or 0,cZ[3]or 0.36,cj
				if cU~='Animations'then c2=ck end
				local c3=ar
				if cV~='Killer'then c3=at end
				for c4,c5 in c3[cS]:GetChildren()do
					if(not c5:FindFirstChild'Config')then continue end
					local c6=cW[c5.Name]
					if not c6 then c6={}cW[c5.Name]=c6 end
					local c7=c6[c_]or c2(c5.Config,c_)
					if(c7)then cX[#cX+1]=c7 if c6[c_]then continue end cN[c7]=c_ cO[c7]=c0 cP[c7]=c1 c6[c_]=c7 end
				end
				local c4=cW[cS]
				if not c4 then c4={}cW[cS]=c4 end
				local c5=as
				if cV~='Killer'then c5=au end
				local c6=c4[c_]or c2(c5[cS].Config,c_)
				if(c6)then
					cX[#cX+1]=c6
					if not c4[c_]then cN[c6]=c_ cO[c6]=c0 cP[c6]=c1 c4[c_]=c6 end
				else z(c_..' doesnt exist in '..cS)end
			end
			return cX
		end
		local function cS(cT,cU,cV)
			local cW={}
			for cX,cY in pairs(cT)do local cZ=cR(cX,cY,cU,cV)for c_,c0 in pairs(cZ)do cW[#cW+1]=c0 end end
			A('Mass Id Search results :',#cW,'unique',cU:lower())
			return cW
		end

		local cT=aS.Extend(
			cS({Slasher={{'Slash',0.2,0.25},{'Behead',0.45,0.15},{'EnragedSlash',0.2,0.25},{'EnragedBehead',0.45,0.15},{'GashingWoundStart',0.36}},c00lkidd={{'Attack',0.1,0.3}},JohnDoe={{'Slash',0.4,0.25}},Sixer={{'Slash/Slash',0.3,0.25}},Noli={{'Stab',0.35,0.25}},['1x1x1x1']={{'Slash',0.4,0.25}},Nosferatu={{'Slash',0.3,0.3}},Azure={{'Slash',0.22,0.25},{'GolemSlash',0.35,0.25}},Stalker={{'Swipe1',0.25,0.2},{'Swipe2',0.25,0.2},{'Swipe3',0.25,0.2}}},'Animations','Killer'),
			cS({Shedletsky={{'Slash',0.5}}},'Animations','Survivor')
		)
		local cV={}
		for cW,cX in ipairs(a6.Slash.SwingSounds)do cV[cW]=cX cN[cX]='Swing'cO[cX]=0.2 cP[cX]=0.25 end
		for cW,cX in ipairs(ar.Sixer:GetChildren())do
			local cY=cX:FindFirstChild'Config'and Q(cX.Config)
			if cY and cY.Slash and cY.Slash.SwingSounds then
				for cZ,c_ in ipairs(cY.Slash.SwingSounds)do cV[cZ]=c_ cN[cX]='Swing'cO[cX]=0.2 cP[cX]=0.25 end
			end
		end

		local cW=q.CatsakenTrackingTable or{AutoBlockSuccess=0,AutoPunchSuccess=0,RoundsPlayed=0}
		q.CatsakenTrackingTable=cW

		local cX do
			local cY=tick()
			A'Attempting to locate __unpackBufferForTable'
			cX=filtergc('function',{IgnoreExecutor=true,Name='__unpackBufferForTable'},true)
			A(('__unpackBufferForTable found in %.2fs'):format(tick()-cY))
		end

		local cY={
			__unpackBufferForTable=cX,
			GameState=0,
			RoundStart=0,
			HitboxesDuration=0.36,
			LocalIsKiller=bJ.Parent==bA,
			SpoofedCFrame=nil,
			SpoofedVelocity=nil,
			AltSpoofedVelocity=nil,
			RoundGenerators={},
			Killers={},
			Survivors={},
			Items={},
			RoundTools={},
			QuestItems={},
			TaphDebris={},
			BuildermanDebris={},
			DoeDebris={},
			DoeTrailDebris={},
			VeeDebris={},
			GearsDebris={},
			AzureDebris={},
			NosDebris={},
			Minions={},
			CurrentPuzzle=nil,
			NetworkConnections=_G.Catsaken_NetworkConnections or S(bO.SetConnection,1),
			AttackHitboxes=setmetatable({
				Noli={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0,0,2.25)},
				Slasher={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0,0,1.75)},
				c00lkidd={size=Vector3.new(4.5,6,5),offset=Vector3.new(0,0,2)},
				JohnDoe={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(-0.5,0.5,2.25)},
				['1x1x1x1']={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0,0,1.75)},
				Sixer={size=Vector3.new(5,7,9.25),offset=Vector3.new(0,1,3.75)},
				Nosferatu={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0,0,2.25)},
				Azure={size=Vector3.new(4.5,6,8.5),offset=Vector3.new(0,0,2.25)},
				Shedletsky={size=Vector3.new(4,6,5),offset=Vector3.new(0,0,2.75)},
				Stalker={size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0.5,-0.5,2.25)},
				CalculateVelocity=function(cY,cZ,c_)
					local c0=x.LocalPlayer:GetNetworkPing()
					local c1=math.clamp(c0,0,0.12)/1.4+0.06
					local c2=(c1+math.clamp(0.15,0,0.15))/4
					return(c_-cZ)/(c2*2)
				end
			},{__index=function()return{size=Vector3.new(4.5,6,7.5),offset=Vector3.new(0,0,2.75),fake=true}end}),
			Sprint=function(cY,cZ)
				if e(cY)~='table'then return z"expected ':' not '.' calling Forsaken::Sprint"end
				if cZ==nil then local c_=ax.IsSprinting cY:Sprint(not c_)cY:Sprint(c_)end
				if ax.IsSprinting==cZ then return end
				ax.IsSprinting=cZ
				ax.__sprintedEvent:Fire(cZ)
			end,
			GetPlayerRolePath=function(cY,cZ)
				local c_=cZ and cZ.Parent and cZ.Parent~=bB and cZ.Parent.Name
				return c_ and(c_=='Killers'and as or au)
			end,
			GetPlayerRolePathSkin=function(cY,cZ,c_)
				if not c_ or c_==''then return end
				local c0=cZ and cZ.Parent and cZ.Parent~=bB and cZ.Parent.Name
				local c1=c0 and(c0=='Killers'and ar or at)[cZ.Name]
				return c1
			end,
			GetConfig=function(cY,cZ)
				local c_=cZ or bJ
				local c0=cY:GetPlayerRolePath(c_)
				return c0 and c0:FindFirstChild(c_.Name)and Q(c0[c_.Name].Config)
			end,
			GetSkinConfig=function(cY,cZ)
				local c_=cZ or bJ
				local c0=cY:GetPlayerRolePathSkin(c_,c_:GetAttribute'SkinName')
				if not c0 then return end
				return c0:FindFirstChild(c_.Name)and Q(c0[c_.Name].Config)
			end,
			Metas={
				AnimationMetas={
					AutoblockAnimations=cS({Slasher={{'Slash','EnragedSlash'}},JohnDoe={{'Slash'}},Noli={{'Stab'}},['1x1x1x1']={{'Slash'}},Sixer={{'Slash/Slash'}},Nosferatu={{'Slash'}},Azure={{'Slash'},{'GolemSlash'}},c00lkidd={{'Attack'}},Stalker={{'Swipe1','Swipe2','Swipe3'}}},'Animations','Killer'),
					SentinelAnimations=cS({Guest1337={{'Punch'},{'ParryPunch'}},Shedletsky={{'Slash'}},TwoTime={{'LungeStart'},{'Stab'}},JaneDoe={{'Axe'}}},'Animations','Survivor')
				},
				SoundMetas={
					AutoblockSounds=aS.Extend(cS({Slasher={{'Swing',0.2,0.25}},c00lkidd={{'Swing',0.1,0.3}},Nosferatu={{'SlashGround',0.3,0.3}},Noli={{'Swing',0.35,0.25}},JohnDoe={{'Swing',0.4,0.25}},Azure={{'Slash',0.22,0.25}},['1x1x1x1']={{'Swing',0.4,0.25}}},'Sounds','Killer'),cV),
					AutoCloneSounds=aS.Extend(cS({Slasher={{'Swing',0.2,0.25},{'Behead',0.2,0.25},{'GashingWoundSwing',0.36}},c00lkidd={{'Swing',0.1,0.3},{'WalkspeedOverrideLunge',0.5}},Nosferatu={{'SlashGround',0.3,0.3}},Noli={{'Swing',0.35,0.25}},JohnDoe={{'Swing',0.4,0.25}},Azure={{'Slash',0.22,0.25}},['1x1x1x1']={{'Swing',0.4,0.25}}},'Sounds','Killer'),cV)
				},
				HitboxSizesMeta={SlasherGashingWoundSwing={size=Vector3.new(8,4,8),offset=Vector3.new(0,0,2.25)},SlasherBehead={size=Vector3.new(8,2,7),offset=Vector3.new(0,0,2)}}
			},
			UsingWalkspeedOverride=false,
			LungingWalkspeedOverride=false,
			WalkspeedOverrideAnimations={},
			WalkspeedOverrideEndedAnims={},
			WalkspeedOverrideLoopAnims={},
			GearHighlightsStore={},
			LastGuestAbility=0,
			IsCharging=false,
			IsSkating=false
		}

		D(bM.Event,function(cZ)cY.LocalIsKiller=cZ.Parent==bA end)
		cY.FixSprinting=function()L(ax.IsSprintKeyHeld,function(...)return ax.IsSprinting end)end
		b(cY.FixSprinting,function(cZ)z('Could not call Forsaken.FixSprinting due to',cZ)end)

		D(y.Idled,function()
			local cZ=m'VirtualInputManager'
			cZ:SendMouseButtonEvent(0,0,0,true,c,0)
			cZ:SendMouseButtonEvent(0,0,0,false,c,0)
			cZ:Destroy()
		end)

		local cZ,c_,c0,c1={},{},{},{}
		local function c2(c3,c4,c5,c6)
			local function c7(c8)
				if c8:IsA'BasePart'then return c8 end
				if c8:IsA'Model'then return c8.PrimaryPart or c8:FindFirstChildWhichIsA('BasePart',true)end
			end
			local c8=c3 and c7(c3)
			if not c8 then return end
			local c9,da=type(c6)=='table'and c6 or nil,m'BillboardGui'
			da.AlwaysOnTop=true
			da.Size=UDim2.fromScale(14,1)
			da.StudsOffset=Vector3.new(0,c9 and c9.Offset or 0,0)
			da.ResetOnSpawn=false
			da.MaxDistance=math.huge
			da.Adornee=c8
			da.Enabled=false
			da.Parent=q.LabelEspBB
			local db=m'TextLabel'
			db.BackgroundTransparency=1
			db.Size=UDim2.fromScale(1,1)
			db.RichText=true
			db.Font=c9 and c9.Font or Enum.Font.GothamBold
			db.TextStrokeTransparency=0.5
			db.Text=c9 and''or tostring(c6)
			db.Parent=da
			db.TextSize=14
			local dd={Object=c3,BB=da,Label=db,Display=c9,Flag=c5,ColorFlag=c4}
			c1[#c1+1]=dd
			SLE()
			return dd
		end

		if aV and aW and cY.NetworkConnections and cY.NetworkConnections.CreateProjectile then
			cY.OldProjectileCreate=clonefunction(cY.NetworkConnections.CreateProjectile.Callback)
			local function c3(c4)
				local c5=c4.Model
				if c5 then
					if c5:IsA'Model'then local c6=c5:GetExtentsSize()return math.max(c6.X,c6.Y)
					elseif c5:IsA'BasePart'then return math.max(c5.Size.X,c5.Size.Y)end
				end
				return 1
			end
			local function c4(c5)
				local c6,c7=c5.InitialCFrame.Position,c5.InitialVelocity
				local c8,c9=c5.Gravity or 0,c3(c5)
				local da=aV:FindLeadShot(c6,c7,c7.Magnitude,c6,Vector3.zero,c8)
				if not da or da==c6 then
					local db=c5.Model.Name=='HumanoidRootProjectile'and 10 or 3
					da=c6+c7*db+Vector3.new(0,c8*0.5*db*db,0)
				end
				local db,dc,dd=(da-c6).Magnitude,g(1,0,0),m'Part'
				dd.Name='ESP_Line_'..tostring(c5.UUID or'Unknown')
				dd.Anchored=true dd.CanCollide=false dd.CanQuery=false dd.CanTouch=false dd.CastShadow=false
				dd.Material=Enum.Material.Plastic dd.Color=dc dd.Transparency=0.5
				dd.Size=Vector3.new(c9,c9,db)
				dd.CFrame=CFrame.lookAt(c6,da)*CFrame.new(0,0,-db*0.5)
				dd.Parent=d
				local de=m'BoxHandleAdornment'
				de.Size=dd.Size de.AlwaysOnTop=true de.ZIndex=10 de.Color3=dc de.Transparency=0.4
				de.Adornee=dd de.CFrame=CFrame.new() de.Parent=dd
				return dd,de,da,c9
			end
			local c5=10
			cY.NetworkConnections.CreateProjectile.Callback=function(c6,c7)
				j(2)
				if b5.ProjectilesEsp.Value then
					l(function()
						j(2)
						if not(c6.InitialCFrame and c6.InitialVelocity and c6.Model and c6.UUID)then return end
						local c8,c9,da,db=c4(c6)
						local dc,dd,de=c6.InitialCFrame.Position,c6.InitialVelocity,c6.Gravity or 0
						local df=(da-dc)df=df.Magnitude>1e-4 and df.Unit or Vector3.zero
						local dg,dh=0
						local function di()dh:Disconnect()dh=nil c8:Destroy()end
						dh=X.Heartbeat:Connect(function(dj)
							dg+=dj
							local dk=c6.Model
							if unloaded or R or not c8.Parent or c6.Running==false or dg>=c5 then return di()end
							local dl
							if dk and dk.Parent then dl=dk:GetPivot().Position else dl=dc+dd*dg+Vector3.new(0,de*0.5*dg*dg,0)end
							local dm=da-dl
							local dn=dm.Magnitude
							if dn<=0.5 or df:Dot(dm.Unit)<=0 then return di()end
							local dp=Vector3.new(db,db,dn)
							c8.Size=dp
							c8.CFrame=CFrame.lookAt(dl,da)*CFrame.new(0,0,-dn*0.5)
							c9.Size=dp
						end)
					end,function(c8)z('error in projectile hook:',c8)end)
				end
				cY.OldProjectileCreate(c6,c7)
			end
		end

		cY.Metas.AttackIdToWindup=cO
		cY.Metas.AttackIdToName=cN
		cY.Metas.AttackidToLinger=cP
		_G.Catsaken_NetworkConnections=cY.NetworkConnections

		D(bu.ChildAdded,function(c7)
			if c7.Name=='PlayerInfo'then
				c7:WaitForChild'PlayerIcon'
				bv=c7
				if b5.NameHider.Value then
					local function c8()
						for c9,da in ipairs(bv:GetDescendants())do
							if da:IsA'TextLabel'or da:IsA'TextButton'or da:IsA'TextBox'then da.Text=da.Text:gsub(ai,b6.NameHiderText.Value)
							elseif da.Name=='PlayerIcon'and da.Image=='rbxthumb://type=AvatarHeadShot&id='..y.UserId..'&w=420&h=420'then da.Image=getcustomasset(b6.NameHiderIcon.Value)end
						end
					end
					c8()
					c7.PlayerIcon:GetPropertyChangedSignal'Image':Once(c8)
				end
			elseif c7.Name=='1x1x1x1Popup'and b5.AutoClearPopups.Value then
				c7:Destroy()
			end
		end)

		D(bw.ChildAdded,function(c7)
			if c7.Name==ai and c7:FindFirstChild('ShowcaseFrame',true)and b5.NameHider.Value then
				local c8=c7:WaitForChild'BodyFrame':WaitForChild'ProfileFrame':WaitForChild'PlayerFrame':WaitForChild'AvatarImage'
				local function c9()
					for da,db in pairs(c7:GetDescendants())do
						if db:IsA'TextLabel'or db:IsA'TextButton'or db:IsA'TextBox'then db.Text=db.Text:gsub(ai,b6.NameHiderText.Value)
						elseif db:IsA'ImageLabel'and db.Name=='AvatarImage'then db.Image=getcustomasset(b6.NameHiderIcon.Value)end
					end
				end
				c9()
				c8:GetPropertyChangedSignal'Image':Once(c9)
			end
		end)

		if a7 then
			local c7,c8,c9=cY.WalkspeedOverrideAnimations,cY.WalkspeedOverrideEndedAnims,cY.WalkspeedOverrideLoopAnims
			table.insert(c7,a7.Animations.WalkspeedOverrideStart)
			table.insert(c8,a7.Animations.WalkspeedOverrideHit)
			table.insert(c8,a7.Animations.WalkspeedOverrideMiss)
			table.insert(c9,a7.Animations.WalkspeedOverrideLoop)
			for da,db in ar.c00lkidd:GetChildren()do
				if(not db:FindFirstChild'Config')then continue end
				local dc=Q(db:FindFirstChild'Config')
				if(not dc.Animations)then continue end
				if(dc.Animations.WalkspeedOverrideStart)and not table.find(c7,dc.Animations.WalkspeedOverrideStart)then table.insert(c7,dc.Animations.WalkspeedOverrideStart)end
				if(dc.Animations.WalkspeedOverrideHit)and not table.find(c8,dc.Animations.WalkspeedOverrideHit)then table.insert(c8,dc.Animations.WalkspeedOverrideHit)end
				if(dc.Animations.WalkspeedOverrideMiss)and not table.find(c8,dc.Animations.WalkspeedOverrideMiss)then table.insert(c8,dc.Animations.WalkspeedOverrideMiss)end
				if(dc.Animations.WalkspeedOverrideLoop)and not table.find(c9,dc.Animations.WalkspeedOverrideLoop)then table.insert(c9,dc.Animations.WalkspeedOverrideLoop)end
			end
		end

		local function c7()return am:FindFirstChild'Map'end
		local c8,c9={}
		local function da(...)c8[#c8+1]={...}end
		local function db()if bJ.Parent==bB then return 0 else return 1 end end
		D(bM.Event,function(dc)
			cY.GameState=db()
			if c9==1 and cY.GameState==0 then cW.RoundsPlayed=cW.RoundsPlayed+1 end
			c9=cY.GameState
			for dd=1,#c8 do local de=c8[dd]if cY.GameState==1 then(de[1]or r)()else(de[2]or r)()end end
		end)
		cY.GameState=db()
		c9=cY.GameState

		local function dd(de)
			local df=bK
			if(not df)then return end
			local dg,dh
			for di,dj in cY.RoundGenerators do
				if(dj:FindFirstChild'Positions'and dj.Positions:FindFirstChild'Center'and(dj.Positions.Center.Position-df.Position).Magnitude<=7)then dg=dj dh=di break end
			end
			if(de)then return dh else return dg end
		end
		local function de(df)
			local dg=aS.Extend(cY.Survivors,cY.Killers)
			for dh,di in dg do
				local dj=di:FindFirstChild'HumanoidRootPart'
				if(not dj)then continue end
				if(di:GetAttribute'Username'==ai)then continue end
				if(df:FindFirstChild'Positions'and df.Positions:FindFirstChild'Center'and(df.Positions.Center.Position-dj.Position).Magnitude<=40)then return true end
			end
			return false
		end
		local function di(dj)
			local dk={}
			for dl,dm in ipairs(cY.Killers)do if(dj~=nil and dm.Name~=dj)then continue end dk[#dk+1]=dm:GetAttribute'Username'end
			return dk
		end
		local function dj(dk)return bw:FindFirstChild'AbilityContainer'and bw.AbilityContainer:FindFirstChild(dk)end
		local function dk(dl)
			local dm=bJ
			if(not dm)then return end
			if dm:GetAttribute'Ragdolling'then return end
			if dm:GetAttribute'AbilitiesDisabled'then return end
			if dm:GetAttribute'UsingAnimations'then return end
			if dm:FindFirstChildOfClass'Tool'then return end
			local dn=dj(dl)
			if(not dn)then return end
			if(dn:FindFirstChild'NoCharges'and not d:GetAttribute'ChargesDisabled')or dn:FindFirstChild'Helpless'then return end
			return dn.CooldownTime.Text==''or d:GetAttribute'CooldownsDisabled'
		end
		local dn do
			local dp
			dn=function(dq,dr)
				local ds=bJ
				local dt,du=ds and ds:FindFirstChild'HumanoidRootPart',dq and dq:FindFirstChild'HumanoidRootPart'
				if not(dt and du)then return end
				if dt.Anchored or du.Anchored then return end
				if dp then return end
				dp=true
				local dv=dt.Position
				dt.CFrame=CFrame.new(dv,Vector3.new(du.Position.X,dv.Y,du.Position.Z))
				dp=false
			end
		end
		local function dr(ds,dt,du)
			local dv=m'Part'
			dv.Name='RANGEVIS'
			dv.Anchored=true dv.CanCollide=false dv.CanQuery=false dv.CanTouch=false
			dv.Transparency=0.5 dv.Color=f(255,0,0)dv.Material=Enum.Material.ForceField
			dv.Shape=Enum.PartType.Cylinder dv.Parent=ds
			c0[#c0+1]={Circle=dv,RangeX=dt*2,RangeZ=du*2,Object=ds}
			return dv
		end

		do
			local function ds(dt)local du=m'BindableEvent'C[dt]=du return du end
			local du,dv,dw,dx,dy,dz,dA,dB,dC,dD,dE,dF,dG,dH,dI,dJ,dK,dL,dM,dN,dO,dP,dQ,dR,dS,dT,dU,dV,dW,dX=ds'__ItemCreated',ds'__ToolCreated',ds'__GeneratorCreated',ds'__KillerCreated',ds'__SurvivorCreated',ds'__AzureCreated',ds'__TaphCreated',ds'__BuildermanCreated',ds'__DigitalFootprintCreated',ds'__TrailCreated',ds'__PuddleCreated',ds'__GearCreated',ds'__EntityCreated',ds'__VeeCreated',ds'__QuestCreated',{},{},{},{},{},{},{},{},{},{},{},{},{},{},{}
			local function dY(dZ)
				if dZ.Name~='Noli'then return false end
				for d_,d0 in ipairs(bA:GetChildren())do
					if d0~=dZ and d0:GetAttribute'Username'==dZ:GetAttribute'Username'then
						a(function()if d0:FindFirstChild'HIFORSAKEN'then d0.HIFORSAKEN:Destroy()end end)
						return true
					end
				end
			end
			local dZ=bA:GetChildren()
			for d_=1,#dZ do
				local d0=dZ[d_]
				if(d0:GetAttribute'Username'~=nil and not dY(d0))then
					cY.MainKiller=d0 cY.Killers[#cY.Killers+1]=d0
					dJ[d0]=d0:GetPropertyChangedSignal'Parent':Once(function()dJ[d0]=nil table.remove(cY.Killers,table.find(cY.Killers,d0))cY.MainKiller=nil end)
					dx:Fire(d0)
				end
			end
			D(bA.ChildAdded,function(d_)
				if not dY(d_)then
					cY.MainKiller=d_ cY.Killers[#cY.Killers+1]=d_
					dJ[d_]=d_:GetPropertyChangedSignal'Parent':Once(function()dJ[d_]=nil table.remove(cY.Killers,table.find(cY.Killers,d_))cY.MainKiller=nil end)
					dx:Fire(d_)
				end
			end)
			local d_,d0,d1=tick(),di'Nosferatu',{'Tool',[[BasePart#MisterBeast, BasePart#GolemStatue, Model#VineModel, Model#GroundBulb, Model#GroundBulbModel]],'Workspace >> MeshPart#Model','#Ingame > #Map > #GearsTest >> Model#Gear','#Ingame > #Map > #Generator','#Ingame > Model#SubspaceTripmine','#Ingame > Model#BuildermanDispenser, Model#BuildermanSentry','#Ingame > BasePart#Trail, BasePart#Shadow','#Ingame > #PizzaDeliveryRig, #1x1x1x1Zombie'}
			for d2,d3 in ipairs(bz:GetChildren())do
				if d3.Name=='Taph'then d1[#d1+1]='#Ingame > '..d3.Name..'TaphTripwire'
				elseif d3.Name=='Veeronica'then d1[#d1+1]='#Ingame > '..d3.Name..'Spray'end
			end
			for d2,d3 in ipairs(d0)do d1[#d1+1]=d3..'Puddle'end
			local d2=table.concat(d1,', ')
			local d3,d4=d:QueryDescendants(d2),d.Map:FindFirstChild'Lobby'
			local function d5(d6)
				if d4 and d6:IsDescendantOf(d4)then return end
				if d6:IsDescendantOf(by)then return end
				local d7=d6.Name
				if d6:IsA'MeshPart'then
					if(d6.MeshId==bG or d6.MeshId==bH)then
						cY.QuestItems[#cY.QuestItems+1]=d6
						dX[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dX[d6]=nil table.remove(cY.QuestItems,table.find(cY.QuestItems,d6))end)
						dI:Fire(d6)
					end
				elseif d6:IsA'Tool'then
					if not table.find(cY.Survivors,d6.Parent)then
						cY.RoundTools[#cY.RoundTools+1]=d6
						dM[d6]=d6:GetPropertyChangedSignal'Parent':Connect(function()if not d6.Parent or d6.Parent.Name=='Backpack'then dM[d6]=nil table.remove(cY.RoundTools,table.find(cY.RoundTools,d6))end end)
						dv:Fire(d6)
						if table.find({'BloxyCola','Medkit'},d7)then
							cY.Items[#cY.Items+1]=d6
							dL[d6]=d6:GetPropertyChangedSignal'Parent':Connect(function()if not d6.Parent or d6.Parent.Name=='Backpack'then dL[d6]=nil table.remove(cY.Items,table.find(cY.Items,d6))end end)
							du:Fire(d6)
						end
					end
				elseif d7=='Generator'and d6:IsA'Model'and d6:WaitForChild('Main',10)then
					if not table.find(cY.RoundGenerators,d6)then
						cY.RoundGenerators[#cY.RoundGenerators+1]=d6
						dN[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dN[d6]=nil table.remove(cY.RoundGenerators,table.find(cY.RoundGenerators,d6))end)
						dw:Fire(d6)
					end
				elseif(table.find({'VineModel','GroundBulb','GroundBulbModel','MisterBeast','GolemStatue'},d7)and(d6:FindFirstChild'RootPart'or d6:FindFirstChild'HumanoidRootPart'))then
					if not table.find(cY.AzureDebris,d6)then
						cY.AzureDebris[#cY.AzureDebris+1]=d6
						dO[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dO[d6]=nil table.remove(cY.AzureDebris,table.find(cY.AzureDebris,d6))end)
						dz:Fire(d6)
					end
				elseif(d7:find'TaphTripwire'or d7=='SubspaceTripmine'and d6.Parent==am)then
					if not table.find(cY.TaphDebris,d6)then
						if d7=='SubspaceTripmine'and not d6:WaitForChild('SubspaceBox',1)then return z(d7,'failed to load SubspaceBox')end
						cY.TaphDebris[#cY.TaphDebris+1]=d6
						dP[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dP[d6]=nil table.remove(cY.TaphDebris,table.find(cY.TaphDebris,d6))end)
						dA:Fire(d6)
					end
				elseif(d7=='BuildermanSentry'or d7=='BuildermanDispenser')then
					if not table.find(cY.BuildermanDebris,d6)then
						cY.BuildermanDebris[#cY.BuildermanDebris+1]=d6
						dQ[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dQ[d6]=nil table.remove(cY.BuildermanDebris,table.find(cY.BuildermanDebris,d6))end)
						dB:Fire(d6)
					end
				elseif(d7=='Shadow')then
					if not table.find(cY.DoeDebris,d6)then
						cY.DoeDebris[#cY.DoeDebris+1]=d6
						dR[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dR[d6]=nil table.remove(cY.DoeDebris,table.find(cY.DoeDebris,d6))end)
						dC:Fire(d6)
					end
				elseif(d7=='Trail')then
					if not table.find(cY.DoeTrailDebris,d6)then
						cY.DoeTrailDebris[#cY.DoeTrailDebris+1]=d6
						dS[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dS[d6]=nil table.remove(cY.DoeTrailDebris,table.find(cY.DoeTrailDebris,d6))end)
						dD:Fire(d6)
					end
				elseif(d7:sub(-6)=='Puddle'and x:FindFirstChild(d7:sub(1,-7)))then
					if not table.find(cY.NosDebris,d6)then
						cY.NosDebris[#cY.NosDebris+1]=d6
						dT[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dT[d6]=nil table.remove(cY.NosDebris,table.find(cY.NosDebris,d6))end)
						dE:Fire(d6)
					end
				elseif(d7=='Gear')then
					if not table.find(cY.GearsDebris,d6)then
						cY.GearsDebris[#cY.GearsDebris+1]=d6
						dU[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dU[d6]=nil table.remove(cY.GearsDebris,table.find(cY.GearsDebris,d6))end)
						dF:Fire(d6)
					end
				elseif((d7=='PizzaDeliveryRig'or d7=='1x1x1x1Zombie')and d6.Parent==am)then
					if not table.find(cY.Minions,d6)then
						if not(d6:WaitForChild('HumanoidRootPart',7)and d6:WaitForChild('Humanoid',7))then return end
						cY.Minions[#cY.Minions+1]=d6
						dV[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dV[d6]=nil table.remove(cY.Minions,table.find(cY.Minions,d6))end)
						dG:Fire(d6)
					end
				elseif(d7:sub(-5)=='Spray'and x:FindFirstChild(d7:sub(1,-6)))then
					if not table.find(cY.VeeDebris,d6)then
						cY.VeeDebris[#cY.VeeDebris+1]=d6
						dW[d6]=d6:GetPropertyChangedSignal'Parent':Once(function()dW[d6]=nil table.remove(cY.VeeDebris,table.find(cY.VeeDebris,d6))end)
						dH:Fire(d6)
					end
				end
			end
			for d6=1,#d3 do l(b,d5,function(d7)z('error in descendant management:',d7)end,d3[d6])end
			A(('Descendants step done in %.1fs'):format(tick()-d_))
			local function d6(d7)
				cY.Survivors[#cY.Survivors+1]=d7
				dK[d7]=d7:GetPropertyChangedSignal'Parent':Once(function()dK[d7]=nil table.remove(cY.Survivors,table.find(cY.Survivors,d7))end)
				dy:Fire(d7)
			end
			local d7=bz:GetChildren()
			for d8=1,#d7 do d6(d7[d8])end
			D(bz.ChildAdded,d6)
			D(d.DescendantAdded,function(d8)b(d5,function(d9)z('error in descendant management:',d9)end,d8)end)
		end

		local function ds()
			local dt={}
			for du,dv in ipairs(x:GetPlayers())do if dv:GetAttribute'SpectateTargetUserId'==y.UserId then table.insert(dt,dv.Name)end end
			return table.concat(dt,', ')
		end
		local function du()return b5.AutoCompleteDotsConnect.Value end
		local function dv()return b5.AutoCompleteFlowGame.Value end
		local function dw()return b5.AutoCompleteLockpick.Value end
		local function dx()return b5.AutoCompleteGear.Value end
		local function dy(dz)
			local dA,dB={},{}
			for dC,dD in dz.Blobs do
				local dE=dA[dD]
				if not dE then dE={}dA[dD]=dE dB[#dB+1]=dE end
				dE[#dE+1]=dC
			end
			return dB
		end

		local dz=function()end
		do
			local dA=B()
			dz=function(dB)
				local dC,dD=a(function()
					local dC=dA[dB]
					if not dC then
						local dD=dB:FindFirstChild('Bar',true)
						dD:GetPropertyChangedSignal'Size':Connect(function()
							local dE=dD.Size.X.Scale*100
							dA[dB]=math.floor(math.clamp(dE,0,100)/20)*20
						end)
						local dE=dD.Size.X.Scale*100
						local dF=math.floor(math.clamp(dE,0,100)/20)*20
						dA[dB]=dF
						return dF
					end
					return dC
				end)
				if dC then return dD end
			end
		end

		-- Minigame Hooks (Gears, Lockpick, Dots Connect, Flow Game)
		b(function()
			if not aJ or not aK then return end
			local dA
			dA=L(aJ.new,newcclosure(function(dB,dC,dD)
				local dE=dA(dB,dC,dD)
				l(function()
					if not dx()then return end
					local dF=clonefunction(dC.OnTurn)
					for dG,dH in pairs(dE.__connections)do dH:Disconnect()end
					bD(0.55)
					while not dE.Ended and not R and(y:GetAttribute'Gears'or 0)>0 do
						dF(b6.GearTurnDegrees.Value)
						bD(b6.GearTurnDelay.Value/1000)
					end
					if not dE.Ended and not R and(y:GetAttribute'Gears'or 0)<1 then cY:Sprint()end
				end)
				return dE
			end))
			local dB
			for dC,dD in pairs(aK)do if tostring(dC)=='MinigameKey(ClassValues)'then dB=dD.Start break end end
			local dC
			dC=L(dB,newcclosure(function(dD)
				if dD.Network.Properties:Get'FixerUserId'~=y.UserId then return end
				l(function()
					local dE=dD.__renderer
					if not dE then local dF=tick()repeat dE=dD.__renderer bD()until dE or R or tick()-dF>=0.2 end
					if not dE or R then return end
					local dF=dD.__input
					if not dF then local dG=tick()repeat dF=dD.__input bD()until dF or R or tick()-dG>=0.2 end
					if not dF or R then return end
					cY.CurrentPuzzle=dE
					l(function()repeat X.RenderStepped:Wait()until dF.Ended or not dE.UI.Parent if cY.CurrentPuzzle==dE then cY.CurrentPuzzle=nil end end)
				end)
				return dC(dD)
			end))
		end,function()z'error in gear client hooks'end)

		b(function()
			if not aO or not aL then return end
			local dA
			dA=L(aO.Press,newcclosure(function(dB,dC)
				if b5.LockpickAntiMiss.Value then
					local dD=dB:IsOnTarget(dB:AngleAt(math.max(dC,dB.State.AnchorTime)))
					if not dD then return z"prevented misclick cause you're so trash"end
				end
				return dA(dB,dC)
			end))
			local dB
			for dC,dD in pairs(aL)do if tostring(dC)=='MinigameKey(ClassValues)'then dB=dD.Start break end end
			local dC
			dC=L(dB,newcclosure(function(dD)
				if dD.Network.Properties:Get'FixerUserId'~=y.UserId then return end
				l(function()
					local dE=dD.__renderer
					if not dE then local dF=tick()repeat dE=dD.__renderer bD()until dE or R or tick()-dF>=0.2 end
					if not dE or R then return end
					local dF=dE.Board
					if not dF then local dG=tick()repeat dF=dE.Board bD()until dF or R or tick()-dG>=0.2 end
					if not dF or R then return end
					local dG=dD.__input
					if not dG then local dH=tick()repeat dG=dD.__input bD()until dG or R or tick()-dH>=0.2 end
					if not dG or R then return end
					cY.CurrentPuzzle=dE
					l(function()repeat X.RenderStepped:Wait()until dG.Ended or not dE.UI.Parent if cY.CurrentPuzzle==dE then cY.CurrentPuzzle=nil end end)
					if not dw()then return end
					local dI,dH=(clonefunction(dE.Close))
					dE.Close=function(dJ)if dH then dH:Disconnect()dH=nil end dI(dJ)end
					local dJ=tick()
					dH=X.RenderStepped:Connect(function()
						if tick()-dJ<=0.75 then return nil end
						if dD and dD.Network and dD.__renderer then
							if dF:IsBroken()then dH:Disconnect()dH=nil end
							local dK=d:GetServerTimeNow()
							if dF:IsOnTarget(dF:AngleAt(math.max(dK,dF.State.AnchorTime)))then
								if dF:Press(dK)then dD.Network:FireServer('Press',dK)dD.__renderer:Play(v10)end
							end
						else dH:Disconnect()dH=nil end
						return nil
					end)
				end)
				return dC(dD)
			end))
		end,function(dA)z('error in lock client hooks',dA)end)

		b(function()
			if not aN then return end
			local dA
			dA=L(aN.new,newcclosure(function(dB,...)
				local dC=dA(dB,...)
				if not b5.DotsGridChanger.Value then return dC end
				for dD,dE in dy(dC)do dC:Connect(dE[1],dE[2])end
				local dD,dE,dF,dG=b6.DotsGridModNum.Value,{},0,{}
				for dH,dI in dB do if not dE[dI]then if dF>=dD then continue end dE[dI]=true dF+=1 end dG[#dG+1]=dI end
				local dH=dA(dG,...)
				dH.RealBoard=dC
				dH.Export=function()return dC:Export()end
				return dH
			end))
		end,function(dA)z('error in ConnectBoard.new hook',dA)end)

		b(function()
			local function dA(dB)
				local dC,dD,dE,dF=dB.Board,dB.Renderer,0,tick()
				dB.Dragging=nil
				for dG in dC.Blobs do dC:Disconnect(dG)end
				dD:Render()
				for dG,dH in dy(dC)do
					local dI,dJ=dH[1],dH[2]
					if dB.Ended or not du()then return end
					local dK=b6.DotsMistakeChance.Value
					if dK==0 or(math.random(0,100)>=dK or tick()-dE<=1.5)then
						local dL=false
						if dd()and de(dd())then dL=true else dL=ds()~=''end
						if b5.DotsLegitPuzzles.Value and dL then bD(b6.DotsDelayLegit.Value)else bD(b6.DotsDelay.Value)end
					else dE=tick()bD(math.random(20,50)/100)end
					if dC:Connect(dI,dJ)then dD:Render()dD:Pulse(dJ)end
					if dC:IsSolved()then
						if tick()-dF<=1.4 then bD(1.4-(tick()-dF))end
						dB:__finish()
						dB.Callbacks.OnSolved()
						return
					end
				end
			end
			local function dB(dC)
				local dD,dE,dF=dC.Board,dC.Renderer,{}
				for dG,dH in dy(dD)do local dI=dE:__newLine(dE.Colors[dD:GetColor(dH[1])],0.7)dF[#dF+1]={dI,dH[1],dH[2]}end
				local function dG()for dH,dI in dF do dE:__placeLine(dI[1],dE:ScreenCenter(dI[2]),dE:ScreenCenter(dI[3]))end end
				dG()
				D(dE.Grid:GetPropertyChangedSignal'AbsoluteSize',dG)
			end
			if not aI then return end
			local dC
			dC=L(aI.new,newcclosure(function(...)
				local dD=dC(...)
				local dE=dD.Renderer
				cY.CurrentPuzzle=dE
				l(function()repeat X.RenderStepped:Wait()until dD.Ended or not dE.UI.Parent if cY.CurrentPuzzle==dE then cY.CurrentPuzzle=nil end end)
				if b5.DotsConnectDrawLines.Value then b(dB,function(dF)z('Failed to draw puzzle - '..tostring(dF))end,dD)end
				if du()then l(function()b(dA,function(dG)z('Failed to complete generator - '..tostring(dG))end,dD)end)end
				return dD
			end))
		end,function(dA)z('error in ConnectInput.new hook',dA)end)

		local function dA(dB,dC)
			local dD,dE,dF,dG=dB.Size,dB.Pairs,dB.Dots,{}
			for dH=1,dD*dD do
				local dI,dJ,dK=(dH-1)//dD+1,(dH-1)%dD+1,{}
				if dI>1 then dK[#dK+1]=dH-dD end
				if dI<dD then dK[#dK+1]=dH+dD end
				if dJ>1 then dK[#dK+1]=dH-1 end
				if dJ<dD then dK[#dK+1]=dH+1 end
				dG[dH]=dK
			end
			local function dH(dI,dJ)return math.abs((dI-1)//dD-(dJ-1)//dD)+math.abs((dI-1)%dD-(dJ-1)%dD)end
			local function dI(dJ,dK,dL)
				local dM,dN,dO={[dJ]=false},{dJ},1
				while dO<=#dN do
					local dP=dN[dO]dO+=1
					if dP==dK then local dQ={}while dP do table.insert(dQ,1,dP)dP=dM[dP]end return dQ end
					local dQ=dG[dP]
					local dR=math.random(#dQ)
					for dS=0,#dQ-1 do
						local dT=dQ[(dS+dR)%#dQ+1]
						if dM[dT]==nil and not dL[dT]and(dF[dT]==nil or dT==dK)then dM[dT]=dP dN[#dN+1]=dT end
					end
				end
				return nil
			end
			local dJ={}
			for dK in dE do dJ[#dJ+1]=dK end
			table.sort(dJ,function(dK,dL)return dH(dE[dK][1],dE[dK][2])<dH(dE[dL][1],dE[dL][2])end)
			for dK=1,3000 do
				if dC and dK%200==0 then bD()end
				if dK>1 then for dL=#dJ,2,-1 do local dM=math.random(dL)dJ[dL],dJ[dM]=dJ[dM],dJ[dL]end end
				local dL,dM,dN={},{},true
				for dO,dP in dJ do
					local dQ=dI(dE[dP][1],dE[dP][2],dL)
					if not dQ then dN=false break end
					for dR,dS in dQ do dL[dS]=true end
					dM[dP]=dQ
				end
				if dN then return dM end
				if dK%200==0 then bD()end
			end
			return nil
		end

		l(function()
			if not aM then return end
			local function dB(dC,dD)
				local dE,dF,dG={},{},0
				while#dF<dD and dG<500 do
					dG+=1
					local dH=math.random(dC*dC)
					if not dE[dH]then
						local dI,dJ,dK,dL={dH},{[dH]=true},dH,math.random(2,math.max(2,dC))
						while#dI<dL do
							local dM,dN=aM.ToRowCol(dC,dK)
							local dO={}
							for dP,dQ in{{-1,0},{1,0},{0,-1},{0,1}}do
								local dR,dS=dM+dQ[1],dN+dQ[2]
								if dR>=1 and dR<=dC and dS>=1 and dS<=dC then
									local dT=aM.ToIndex(dC,dR,dS)
									if not dE[dT]and not dJ[dT]then dO[#dO+1]=dT end
								end
							end
							if#dO==0 then break end
							dK=dO[math.random(#dO)]
							dI[#dI+1]=dK
							dJ[dK]=true
						end
						if#dI>=2 then for dM,dN in dI do dE[dN]=true end dF[#dF+1]={dI[1],dI[#dI]}end
					end
				end
				return dF
			end
			local dC
			dC=L(aM.new,newcclosure(function(dD,dE,...)
				local dF=dC(dD,dE,...)
				if not b5.GeneratorGridMod.Value then return dF end
				local dG=dA(dF)
				if not dG then z'Flow: real board unsolvable, using real board'return dF end
				for dH,dI in dG do dF.Paths[dH]=table.clone(dI)end
				dF:__rebuild()
				local dH=b6.GeneratorGridModNum.Value
				local dI=math.max(2,math.round(#dE*(dH*dH)/(dD*dD)))
				local dJ=dC(dH,dB(dH,dI),...)
				dJ.RealBoard=dF
				dJ.Export=function()return dF:Export()end
				return dJ
			end))
		end)

		b(function()
			local function dB(dC,dD)
				local dE,dF,dG,dH=dC.Board,dC.Renderer,0,tick()
				for dI in dE.Pairs do dE.Paths[dI]={}end
				dE:__rebuild()
				dF:Render()
				for dI=1,#dE.Pairs do
					local dJ=dD[dI]
					dE:Begin(dJ[1])
					dF:Render()
					for dK=2,#dJ do
						if dC.Ended then return end
						if not dv()then dE:Release(dI,false)dF:Render()return end
						local dL=dE:Step(dI,dJ[dK],0)
						dF:Render()
						if dL=='connected'then dF:Pulse(dJ[dK])end
						local dM=b6.GeneratorMistakeChance.Value
						if dM==0 or(math.random(0,100)>=dM or tick()-dG<=1.5)then
							local dN=false
							if dd()and de(dd())then dN=true else dN=ds()~=''end
							if b5.LegitPuzzles.Value and dN then bD(b6.GeneratorLegitPuzzleDelay.Value)else bD(b6.GeneratorPuzzleDelay.Value)end
						else dG=tick()bD(math.random(20,50)/100)end
					end
					dE:Release(dI,false)
					dF:Render()
				end
				if dE:IsSolved()and not dC.Ended then
					if tick()-dH<=1.4 then bD(1.4-(tick()-dH))end
					dC:__finish()
					dC.Callbacks.OnSolved()
				end
			end
			local function dC(dD,dE)
				local dF,dG=dD.Renderer,dD.Board
				local dH,dI=dF.Grid,m'Frame'
				dI.Parent=dH.Parent dI.ZIndex=6 dI.BackgroundTransparency=1 dI.Size=dH.Size
				dI.AnchorPoint=Vector2.new(0.5,0.5)dI.Position=UDim2.fromScale(0.5,0.5)
				local dJ=1/dG.Size
				for dK,dL in dE do
					local dM=dF.Colors[dK]
					for dN,dO in dL do
						local dP,dQ,dR=(dO-1)//dG.Size+1,(dO-1)%dG.Size+1,m'Frame'
						dR.Parent=dI dR.BorderSizePixel=0 dR.BackgroundTransparency=0.7
						dR.BackgroundColor3=g(dM.R/1.2,dM.G/1.2,dM.B/1.2)
						dR.Size=UDim2.fromScale(dJ,dJ)dR.ZIndex=7
						dR.Position=UDim2.fromScale(dJ*(dQ-1),dJ*(dP-1))
					end
				end
			end
			if not aH then return end
			local dD
			dD=L(aH.new,newcclosure(function(...)
				local dE=dD(...)
				local dF,dG=dE.Board,dE.Renderer
				cY.CurrentPuzzle=dG
				l(function()repeat X.RenderStepped:Wait()until dE.Ended or not dG.UI.Parent if cY.CurrentPuzzle==dG then cY.CurrentPuzzle=nil end end)
				local dH,dI=b5.GeneratorHelper.Value,dv()
				if dH or dI then
					l(function()
						local dJ=dA(dF)
						if not dJ then z'Flow: no solution found'return cY:Sprint()end
						if dH then b(dC,function(dK)z('Failed to draw puzzle - '..tostring(dK))end,dE,dJ)end
						if dI then b(dB,function(dL)z('Failed to complete flow game - '..tostring(dL))end,dE,dJ)end
					end)
				end
				return dE
			end))
		end,function(dB)z('error in flowboard hooks',dB)end)

		local function dG(dH,dI)return Random.new():NextNumber(math.min(dH,dI),math.max(dH,dI))end

		-- Minigames UI (Flow Game, Dots Connect, Lockpick, Gears, Nosferatu QTE, Azure QTE)
		ci.FlowGame=cp(cs,{Side='Right',Name='Flow Game'})
		ch.FlowGame=ci.FlowGame:AddTab'Flow Game'
		ch.FlowGameSettings=ci.FlowGame:AddTab'Settings'
		ch.FlowGame:AddToggle('GeneratorHelper',bY('GeneratorHelper',{Text='Draw solution',Tooltip='Draws the solution to the puzzle on the gui'}))
		ch.FlowGame:AddToggle('AutoCompleteFlowGame',bY('AutoCompleteFlowGame',{Text='Auto solve flow game'}))
		ch.FlowGame:AddToggle('GeneratorGridMod',bY('GeneratorGridMod',{Text='Grid size changer',Tooltip='Default = 7x7'}))
		ch.FlowGameSettings:AddSlider('GeneratorGridModNum',bZ('GeneratorGridModNum',{Text='Grid Size',Min=2,Max=30,Rounding=b3(1),Default=7}))
		ch.FlowGameSettings:AddSlider('GeneratorPuzzleDelay',bZ('GeneratorPuzzleDelay',{Text='Puzzle speed',Min=0.02,Max=1,Rounding=b3(0.01),Suffix='s',Default=0.08}))
		ch.FlowGameSettings:AddToggle('LegitPuzzles',bY('LegitPuzzles',{Text='Use legit speed',Tooltip=[[Uses a different speed when somebody is nearby or you are being spectated]]}))
		ch.FlowGameSettings:AddSlider('GeneratorLegitPuzzleDelay',bZ('GeneratorLegitPuzzleDelay',{Text='\u{2514}\u{2500}\u{2500} Puzzle speed',Min=0.1,Max=2,Rounding=b3(0.01),Suffix='s',Default=0.08}))
		ch.FlowGameSettings:AddSlider('GeneratorMistakeChance',bZ('GeneratorMistakeChance',{Text='Mistake chance',Min=0,Max=95,Rounding=b3(5),Suffix='%',Default=0}))

		ci.DotsConnect=cp(cs,{Side='Left',Name='Dots Connect'})
		ch.DotsConnect=ci.DotsConnect:AddTab'Dots Connect'
		ch.DotsConnectSettings=ci.DotsConnect:AddTab'Settings'
		ch.DotsConnect:AddToggle('DotsConnectDrawLines',bY('DotsConnectDrawLines',{Text='Draw lines',Tooltip='Draws lines on the generator gui to solve the puzzle'}))
		ch.DotsConnect:AddToggle('AutoCompleteDotsConnect',bY('AutoCompleteDotsConnect',{Text='Auto connect lines'}))
		ch.DotsConnect:AddToggle('DotsGridChanger',bY('DotsGridChanger',{Text='Pairs amount changer',Tooltip='No default amount, normal amount of pairs is random'}))
		ch.DotsConnectSettings:AddSlider('DotsGridModNum',bZ('DotsGridModNum',{Text='Pairs',Min=2,Max=11,Rounding=b3(1),Default=7}))
		ch.DotsConnectSettings:AddSlider('DotsDelay',bZ('DotsDelay',{Text='Delay between lines',Min=0.2,Max=2,Rounding=b3(0.01),Suffix='s',Default=0.08}))
		ch.DotsConnectSettings:AddToggle('DotsLegitPuzzles',bY('DotsLegitPuzzles',{Text='Use legit speed',Tooltip=[[Uses a different speed when somebody is nearby or you are being spectated]]}))
		ch.DotsConnectSettings:AddSlider('DotsDelayLegit',bZ('DotsDelayLegit',{Text='\u{2514}\u{2500}\u{2500} Delay between lines',Min=0.2,Max=2,Rounding=b3(0.01),Suffix='s',Default=0.2}))
		ch.DotsConnectSettings:AddSlider('DotsMistakeChance',bZ('DotsMistakeChance',{Text='Mistake chance',Min=0,Max=95,Rounding=b3(5),Suffix='%',Default=0}))

		ch.Lockpick=co(cs,{Side='Right',Name='Lockpick'})
		ch.Lockpick:AddToggle('AutoCompleteLockpick',bY('AutoCompleteLockpick',{Text='Auto complete'}))
		ch.Lockpick:AddToggle('LockpickAntiMiss',bY('LockpickAntiMiss',{Text='No fail penalty',Tooltip=[[If you press at the wrong time it wont reset the progress basically]]}))

		ch.Gears=co(cs,{Side='Left',Name='Gears'})
		ch.Gears:AddToggle('AutoCompleteGear',bY('AutoCompleteGear',{Text='Auto turn gears'}))
		ch.Gears:AddSlider('GearTurnDegrees',bZ('GearTurnDegrees',{Text='Turn degrees',Min=1,Max=90,Rounding=b3(1),Suffix='\u{b0}',Default=10}))
		ch.Gears:AddSlider('GearTurnDelay',bZ('GearTurnDelay',{Text='Turn delay',Min=0,Max=200,Rounding=b3(1),Suffix=' ms',Default=6}))

		ci.MinigamesNosferatu=cp(cs,{Side='Right',Name='Nosferatu QTE'})
		ch.MinigamesNosferatu=ci.MinigamesNosferatu:AddTab'Nos QTE'
		ch.MinigamesNosferatuSettings=ci.MinigamesNosferatu:AddTab'Settings'
		if a4 then
			ch.MinigamesNosferatu:AddToggle('AutoNosferatuReel',bY('AutoNosferatuReel',{Text='Auto reel'}))
			ch.MinigamesNosferatu:AddToggle('NosferatuMinigame',bY('NosferatuMinigame',{Text='Auto escape'}))
			ch.MinigamesNosferatu:AddToggle('NosferatuPenalty',bY('NosferatuPenalty',{Text='No fail penalty'}))
			ch.MinigamesNosferatuSettings:AddSlider('AutoNosEscapeTimeMin',bZ('AutoNosEscapeTimeMin',{Text='Minimum press delay',Min=0,Max=800,Rounding=b3(10),Suffix='ms',Default=0}))
			ch.MinigamesNosferatuSettings:AddSlider('AutoNosEscapeTimeMax',bZ('AutoNosEscapeTimeMax',{Text='Maximum press delay',Min=0,Max=800,Rounding=b3(10),Suffix='ms',Default=0}))
		else ch.MinigamesNosferatu:AddLabel{Text='Unavailable'}end

		ci.MinigamesAzure=cp(cs,{Side='Left',Name='Azure QTE'})
		ch.MinigamesAzure=ci.MinigamesAzure:AddTab'Azure QTE'
		ch.MinigamesAzureSettings=ci.MinigamesAzure:AddTab'Settings'
		if ba then
			ch.MinigamesAzure:AddToggle('AutoDisarmMinigame',bY('AutoDisarmMinigame',{Text='Auto disarm minigame'}))
			ch.MinigamesAzureSettings:AddSlider('AutoDisarmTimeMin',bZ('AutoDisarmTimeMin',{Text='Minimum time',Min=0.5,Max=30,Rounding=b3(0.1),Suffix='s',Default=2.5}))
			ch.MinigamesAzureSettings:AddSlider('AutoDisarmTimeMax',bZ('AutoDisarmTimeMax',{Text='Maximum time',Min=0.5,Max=30,Rounding=b3(0.1),Suffix='s',Default=2.5}))
			ch.MinigamesAzure:AddToggle('InfiniteDisarmAttempts',bY('InfiniteDisarmAttempts',{Text='Infinite disarm attempts',Tooltip=[[Gives you infinite attempts in the minigame when disarming a vine or bulb from azure]]}))
		else ch.MinigamesAzure:AddLabel{Text='Unavailable'}end

		-- ESP Core
		local dH=function()end
		local function dI()
			for dJ,dK in cZ do
				local dL=dK.ColorFlag
				local dM=dL.Value
				local dN={dM:ToHSV()}
				dK.Frame.BackgroundColor3=dM
				dK.Stroke.Color=Color3.fromHSV(dN[1],dN[2],dN[3]/3)
				for dO,dP in pairs(dK.Corners)do dP.X.BackgroundColor3=dM dP.Y.BackgroundColor3=dM end
			end
		end
		do
			local dJ,dK={Vector2.new(0,0),Vector2.new(1,0),Vector2.new(1,1),Vector2.new(0,1)},{{Vector2.new(0,0),Vector2.new(0,0)},{Vector2.new(0,0),Vector2.new(1,0)},{Vector2.new(0,1),Vector2.new(1,0)},{Vector2.new(0,1),Vector2.new(0,0)}}
			dH=function(dL,dM,dN)
				l(function()
					local dO,dP=dL:WaitForChild('HumanoidRootPart',10),dL:WaitForChild('Humanoid',10)
					if not dO then return z('Root missing for',dL)end
					if not dP then return z('Humanoid missing for',dL)end
					local dQ=b6[dM]
					local dR,dS=dQ.Value,m'Frame'
					dS.Parent=H dS.Visible=false dS.BackgroundTransparency=0.8 dS.BorderSizePixel=0 dS.BackgroundColor3=dR
					local dT,dU={dR:ToHSV()},m'UIStroke'
					dU.Parent=dS dU.Color=Color3.fromHSV(dT[1],dT[2],dT[3]/3)
					local dV=m'Frame'
					dV.Parent=H dV.Visible=false dV.Position=UDim2.fromOffset(0,0)dV.Size=UDim2.fromOffset(4,0)dV.BackgroundColor3=f(20,20,20)dV.BorderSizePixel=0
					local dW=m'UIStroke'
					dW.Parent=dV dW.Color=f(0,0,0)dW.Thickness=1
					local dX=m'Frame'
					dX.Parent=dV dX.AnchorPoint=Vector2.new(0,1)dX.Position=UDim2.fromScale(0,1)dX.Size=UDim2.fromScale(1,1)dX.BorderSizePixel=0 dX.BackgroundColor3=g(1,1,1)
					local dY=m'UIGradient'
					dY.Parent=dX
					dY.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,f(255,0,0)),ColorSequenceKeypoint.new(0.5,f(255,255,0)),ColorSequenceKeypoint.new(1,f(0,255,0))}
					dY.Rotation=90
					local dZ={}
					for d_=1,4 do
						local d0,d1=m'Frame',dJ[d_]
						d0.AnchorPoint=d1 d0.Position=UDim2.fromScale(d1.X,d1.Y)d0.Parent=dS d0.BackgroundTransparency=1
						local d2,d3=m'Frame',m'Frame'
						for d4,d5 in{d2,d3}do
							d5.Size=UDim2.fromOffset(1,1)
							local d6=dK[d_][d4]
							d5.AnchorPoint=d6 d5.Position=UDim2.fromScale(d6.X,d6.Y)d5.BackgroundTransparency=0 d5.BackgroundColor3=dR d5.BorderSizePixel=0 d5.Parent=d0
						end
						dZ[d_]={Frame=d0,X=d2,Y=d3}
					end
					cZ[#cZ+1]={Root=dO,Humanoid=dP,Frame=dS,Stroke=dU,HealthBar=dV,HealthBarFill=dX,Corners=dZ,ToggleFlag=b5[dN],Character=dL,ColorFlag=dQ}
				end)
			end
		end

		local function dJ(dK,dL,dM,dN,dO)
			local dP=m'Highlight'
			dP.Name=dM or'HIFORSAKEN'
			dP.Parent=dK
			dP.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
			dP.Enabled=false
			local dQ,dQ2,dQ3
			local function dR()
				if dQ then dQ:Disconnect()dQ=nil end
				if dQ2 then dQ2:Disconnect()dQ2=nil end
				if dQ3 then dQ3:Disconnect()dQ3=nil end
			end
			dQ=dP:GetPropertyChangedSignal'Parent':Connect(function()
				if R or dP:GetAttribute'DESTROYED'then dR()return end
				if not a(function()dP.Parent=dK end)then dR()end
			end)
			if not dP.Parent then return dR()end
			dP.Parent.Destroying:Once(function()dR()end)
			local dS={Model=dK,Flag=dO or dL:match'(.+)Color',Highlight=dP,OnlyOutline=dN}
			c_[dK]=dS
			local dT,dU,dV=`CHAMS{Y:GenerateGUID()}`,true,dK:IsA'Tool'
			dQ2=dK:GetPropertyChangedSignal'Parent':Connect(function()
				if not dK.Parent then dR()dP:SetAttribute('DESTROYED',true)dP:Destroy()c_[dK]=nil return X:UnbindFromRenderStep(dT)end
				dU=not dV or not dK:IsDescendantOf(bz)
			end)
			dQ3=dK.ChildAdded:Connect(function(dW)if dW:IsA'Highlight'and dW~=dP then dW:Destroy()end end)
			X:BindToRenderStep(dT,Enum.RenderPriority.Camera.Value+1,function()
				b(function()
					local dW,dX,dY,dZ,d_,d0,d1,d2=b5[dS.Flag],b6[dL],b5.NoOutlineESP.Value,b5.OutlineOnlyESP.Value,b6.OutlineWhiteness.Value,b6.OutlineTransparency.Value,b6.FillTransparency.Value,dS.OnlyOutline
					if e(d_)~='number'then return end
					if not dW.Value then dR()dP:SetAttribute('DESTROYED',true)dP:Destroy()c_[dK]=nil return X:UnbindFromRenderStep(dT)end
					dP.Enabled=dU
					local d3,d4=dZ or d2,dX.Value
					local d5,d6,d7=d4:ToHSV()
					if not d3 then local d8=d_/100 d7=d7+(1-d7)*d8 d6=d6*(1-d8)end
					dP.OutlineColor=Color3.fromHSV(d5,d6,d7)
					dP.FillColor=d4
					dP.FillTransparency=d3 and 1 or d1/100
					if dY and not d2 then dP.OutlineTransparency=1 else dP.OutlineTransparency=d0/100 end
				end,function(dW)z('error in chams esp:',dW)end)
			end)
			return dS
		end

		-- Stamina Tab (Only Killer & Survivor Stamina Settings + Enabling Toggles)
		ch.Main=co(cu,{Side='Left',Name='Main'})
		local dK,dL,dM,dN={MaxStamina=tostring(ax.DefaultConfig.MaxStamina),StaminaLoss=tostring(ax.DefaultConfig.StaminaLoss),StaminaGain=tostring(ax.DefaultConfig.StaminaGain)},{MaxStamina=100,StaminaLoss=10,StaminaGain=20},{MaxStamina=tostring(ax.DefaultConfig.MaxStamina),StaminaLoss=tostring(ax.DefaultConfig.StaminaLoss),StaminaGain=tostring(ax.DefaultConfig.StaminaGain)},{MaxStamina=110,StaminaLoss=9.5,StaminaGain=21}
		local function dO()
			local dQ,dP=(bJ.Parent==bA)and dM or dK
			for dR,dS in pairs(dQ)do if(ax[dR]~=tonumber(dS))then dP=true ax[dR]=tonumber(dS)end end
			if dP then ax.__staminaChangedEvent:Fire()end
		end
		ch.Main:AddToggle('StaminaSettingsEnabled',bY('StaminaSettingsEnabled',{Text='Enable stamina settings',[n]=function(dP)
			if cY:GetConfig()and not dP then for dQ,dR in dK do ax[dQ]=cY:GetConfig()[dQ]or dL[dQ]end end
			if dP then cM.add('StaminaSettings',dO,1.5)else cM.disconnect'StaminaSettings'end
		end}))
		ch.Main:AddToggle('FastSprint',bY('FastSprint',{Text='Enable sprint speed settings',[n]=function(dP)
			if not dP then
				cM.disconnect'FastSprint'
				b(function()ax.SprintSpeed=(cY:GetConfig()or{}).SprintSpeed or 26 end,function(dQ)z('error resetting sprint speed:',dQ)end)
			else
				cM.add('FastSprint',function(dQ,dR)
					if dR then
						if dR.Parent==bA then ax.SprintSpeed=b6.KillerSprintSpeed.Value
						elseif dR.Parent==bz then local dS=cY.IsSkating ax.SprintSpeed=dS and 26 or b6.SurvivorSprintSpeed.Value end
					end
				end)
			end
		end}))
		ch.Main:AddToggle('FastWalk',bY('FastWalk',{Text='Enable base speed settings',[n]=function(dP)
			if not dP then
				cM.disconnect'FastWalk'
				b(function()bL:SetAttribute('BaseSpeed',(cY:GetConfig()or{}).Speed or 12)end,function(dQ)z('error resetting base speed:',dQ)end)
			else
				cM.add('FastWalk',function(dQ,dR)
					if dR then
						if dR.Parent==bA then bL:SetAttribute('BaseSpeed',b6.KillerBaseSpeed.Value)
						elseif dR.Parent==bz then bL:SetAttribute('BaseSpeed',b6.SurvivorBaseSpeed.Value)end
					end
				end)
			end
		end}))

		ci.StaminaSettings=cp(cu,{Side='Right',Name='Stamina Settings'})
		for dP=1,2 do
			local dQ,dR,dS=dP>1 and dM or dK,dP>1 and dN or dL,(dP>1 and'Killer'or'Survivor')
			ch[dS..'StaminaSettings']=ci.StaminaSettings:AddTab(dS)
			ch[dS..'StaminaSettings']:AddInput('StaminaOptions_MaxStamina',b1('StaminaOptions_MaxStamina',{ClearTextOnFocus=false,Finished=true,Text='Max Stamina',Default=dR.MaxStamina,Placeholder='Number',ClearTextOnBlur=false,[n]=function(dT)dQ.MaxStamina=dT dO()end,Numeric=true}))
			ch[dS..'StaminaSettings']:AddInput(dS..'StaminaOptions_StaminaLoss',b1(dS..'StaminaOptions_StaminaLoss',{ClearTextOnFocus=false,Finished=true,Text='Stamina Loss',Default=dR.StaminaLoss,Placeholder='Number',ClearTextOnBlur=false,[n]=function(dT)dQ.StaminaLoss=dT dO()end,Numeric=true}))
			ch[dS..'StaminaSettings']:AddInput(dS..'StaminaOptions_StaminaGain',b1(dS..'StaminaOptions_StaminaGain',{ClearTextOnFocus=false,Finished=true,Text='Stamina Gain',Default=dR.StaminaGain,Placeholder='Number',ClearTextOnBlur=false,[n]=function(dT)dQ.StaminaGain=dT dO()end,Numeric=true}))
			ch[dS..'StaminaSettings']:AddSlider(dS..'SprintSpeed',bZ(dS..'SprintSpeed',{Text='Sprint speed',Min=26,Max=30,Rounding=b3(1),Default=26,[n]=function(dT)if dP>1 and not cY.LocalIsKiller then return end if b5.FastSprint.Value then ax.SprintSpeed=dT if ax.IsSprinting then cY:Sprint()end end end}))
			ch[dS..'StaminaSettings']:AddSlider(dS..'BaseSpeed',bZ(dS..'BaseSpeed',{Text='Base speed',Min=4,Max=30,Rounding=b3(1),Default=12,[n]=function(dT)if dP>1 and not cY.LocalIsKiller then return end if b5.FastWalk.Value then bL:SetAttribute('BaseSpeed',dT)end end}))
		end

		local dP=m'Part'
		dP.Anchored=true dP.CanCollide=false dP.Transparency=0.8 dP.Material=Enum.Material.Neon dP.CFrame=CFrame.new(99999,99999999,9999)dP.Parent=d dP:SetAttribute('in',false)

		local dT=cM.funcs
		cM.add('c00lkiddChecker',function()if(not bA:FindFirstChild'c00lkidd')then cY.UsingWalkspeedOverride=false end end,0.25)
		cM.add('EspVisibility',function()
			local dV=cY.GameState==1 or(bJ and d.CurrentCamera.CameraSubject.Parent~=bJ)or(bJ:FindFirstChild'FOVMultipliers'and bJ.FOVMultipliers:FindFirstChild'GhostFov')
			H.Enabled=dV
			G.Enabled=dV
		end,0.1)

		local dV do
			local dW,dX=UDim2.fromOffset,UDim2.fromScale
			dV=X.RenderStepped:Connect(function(dY)
				local dZ=bJ
				j(8)
				for d_=1,#dT do
					local d0=dT[d_]
					if d0 then local d1,d2=a(d0,dY,dZ)j(8)if d1 and d2~=nil then return end end
				end
				for d_=#cZ,1,-1 do
					local d0,d1=b(function()
						local d0=cZ[d_]
						local d1,d2,d3,d4,d5,d6=d0.Root,d0.Humanoid,d0.Frame,d0.Corners,d0.HealthBar,d0.HealthBarFill
						if not(d0.Character and d0.Character.Parent and d1.Parent and d2.Parent and H.Parent and d0.ToggleFlag.Value and d2.Health>0 and(d1.Parent~=bB))then
							d3:Destroy()d5:Destroy()return table.remove(cZ,d_)
						end
						local d7,d8=bx:WorldToScreenPoint(d1.Position-Vector3.new(0,0.5,0))
						if d8 then
							local d9=(d7.Z*math.tan(math.rad(bx.FieldOfView)/2))
							local ea=(bx.ViewportSize.Y/2)/d9
							local eb,ec=5*ea,7*ea
							local ed,ee=d7.X-eb/2,d7.Y-ec/2
							d3.Size=dW(eb,ec)d3.Position=dW(ed,ee)
							d5.Position=dW(ed-6,ee)d5.Size=dW(1+math.clamp(1*ea/10,0.5,1),ec)
							d6.Size=dX(1,math.clamp(d2.Health/d2.MaxHealth,0,1))
							for ef=#d4,1,-1 do
								local eg,eh=d4[ef],math.min(eb/2,math.max(6,eb/5))
								eg.Frame.Size=dW(eh,eh)eg.X.Size=dW(eh,2)eg.Y.Size=dW(2,eh)
							end
							d3.Visible=true d5.Visible=true
						else d3.Visible=false d5.Visible=false end
					end,function(d0)z('error in box esp:',d0)end)
					if d1==false then break end
				end
				for d_=#c0,1,-1 do
					b(function()
						local d0=c0[d_]
						d0.Circle.Size=Vector3.new(0.2,d0.RangeX,d0.RangeZ)
						d0.Circle.CFrame=CFrame.new(d0.Object.Position.X,d0.Object.Position.Y+0.2,d0.Object.Position.Z)*CFrame.Angles(0,0,math.rad(90))
					end,function(d0)z('error in range esp:',d0)end)
				end
			end)
		end

		-- ESP UI
		local dW,dX
		ci.PlayerEsp=cp(ct,{Side='Left',Name='Player Esp'})
		ch.PlayerEsp=ci.PlayerEsp:AddTab'Players'
		ch.PlayerEspColors=ci.PlayerEsp:AddTab'Colors'
		do
			local dY,dZ,d_
			ch.PlayerEsp:AddDivider'Killer'
			ch.PlayerEsp:AddToggle('KillerEspHighlight',bY('KillerEspHighlight',{Text='Highlight',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Killers)do if d2:GetAttribute'Username'~=ai then dJ(d2,'KillerEspColor',nil,nil,'KillerEspHighlight')end end
					dY=C.__KillerCreated.Event:Connect(function(d1)if d1:GetAttribute'Username'~=ai and b5.KillerEspHighlight.Value then dJ(d1,'KillerEspColor',nil,nil,'KillerEspHighlight')end end)
				elseif dY then dY:Disconnect()dY=nil end
			end}))
			ch.PlayerEsp:AddToggle('KillerEspBox',bY('KillerEspBox',{Text='Box',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Killers)do if d2:GetAttribute'Username'~=ai then dH(d2,'KillerEspColor','KillerEspBox')end end
					dZ=C.__KillerCreated.Event:Connect(function(d1)if d1:GetAttribute'Username'~=ai and b5.KillerEspBox.Value then dH(d1,'KillerEspColor','KillerEspBox')end end)
				elseif dZ then dZ:Disconnect()dZ=nil end
			end}))
			ch.PlayerEsp:AddToggle('KillerEspTags',bY('KillerEspTags',{Text='Tags',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Killers)do if d2:GetAttribute'Username'~=ai then l(function()local d3=d2:WaitForChild('HumanoidRootPart',5)if d3 and b5.KillerEspTags.Value then dW(d3,'KillerEspTagColor','KillerEspTags')end end)end end
					d_=C.__KillerCreated.Event:Connect(function(d1)if d1:GetAttribute'Username'~=ai and b5.KillerEspTags.Value then l(function()local d2=d1:WaitForChild('HumanoidRootPart',5)if d2 then dW(d2,'KillerEspTagColor','KillerEspTags')end end)end end)
				elseif d_ then d_:Disconnect()d_=nil end
			end}))
		end
		do
			local dY,dZ,d_
			ch.PlayerEsp:AddDivider'Survivor'
			ch.PlayerEsp:AddToggle('SurvivorEspHighlight',bY('SurvivorEspHighlight',{Text='Highlight',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Survivors)do if d2:GetAttribute'Username'~=ai then dJ(d2,'SurvivorEspColor',nil,nil,'SurvivorEspHighlight')end end
					dY=C.__SurvivorCreated.Event:Connect(function(d1)if b5.SurvivorEspHighlight.Value and d1:GetAttribute'Username'~=ai then dJ(d1,'SurvivorEspColor',nil,nil,'SurvivorEspHighlight')end end)
				elseif dY then dY:Disconnect()dY=nil end
			end}))
			ch.PlayerEsp:AddToggle('SurvivorEspBox',bY('SurvivorEspBox',{Text='Box',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Survivors)do if d2:GetAttribute'Username'~=ai then dH(d2,'SurvivorEspColor','SurvivorEspBox')end end
					dZ=C.__SurvivorCreated.Event:Connect(function(d1)if b5.SurvivorEspBox.Value and d1:GetAttribute'Username'~=ai then dH(d1,'SurvivorEspColor','SurvivorEspBox')end end)
				elseif dZ then dZ:Disconnect()dZ=nil end
			end}))
			ch.PlayerEsp:AddToggle('SurvivorEspTags',bY('SurvivorEspTags',{Text='Tags',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Survivors)do if d2:GetAttribute'Username'~=ai then l(function()local d3=d2:WaitForChild('HumanoidRootPart',5)if d3 and b5.SurvivorEspTags.Value then dX(d3,'SurvivorEspTagColor','SurvivorEspTags')end end)end end
					d_=C.__SurvivorCreated.Event:Connect(function(d1)if b5.SurvivorEspTags.Value and d1:GetAttribute'Username'~=ai then l(function()local d2=d1:WaitForChild('HumanoidRootPart',5)if d2 then dX(d2,'SurvivorEspTagColor','SurvivorEspTags')end end)end end)
				elseif d_ then d_:Disconnect()d_=nil end
			end}))
		end
		do
			local dY,dZ,d_
			ch.PlayerEsp:AddDivider'Zombie/Minion'
			ch.PlayerEsp:AddToggle('EntityEspHighlight',bY('EntityEspHighlight',{Text='Highlight',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Minions)do dJ(d2,'EntityEspColor',nil,nil,'EntityEspHighlight')end
					dY=C.__EntityCreated.Event:Connect(function(d1)if b5.EntityEspHighlight.Value then dJ(d1,'EntityEspColor',nil,nil,'EntityEspHighlight')end end)
				elseif dY then dY:Disconnect()dY=nil end
			end}))
			ch.PlayerEsp:AddToggle('EntityEspBox',bY('EntityEspBox',{Text='Box',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Minions)do dH(d2,'EntityEspColor','EntityEspBox')end
					dZ=C.__EntityCreated.Event:Connect(function(d1)if b5.EntityEspBox.Value then dH(d1,'EntityEspColor','EntityEspBox')end end)
				elseif dZ then dZ:Disconnect()dZ=nil end
			end}))
			ch.PlayerEsp:AddToggle('EntityEspTags',bY('EntityEspTags',{Text='Tags',[n]=function(d0)
				if d0 then
					for d1,d2 in ipairs(cY.Minions)do l(function()local d3=d2:WaitForChild('HumanoidRootPart',5)if d3 and b5.EntityEspTags.Value then dW(d3,'EntityEspTagColor','EntityEspTags')end end)end
					d_=C.__EntityCreated.Event:Connect(function(d1)if b5.EntityEspTags.Value then l(function()local d2=d1:WaitForChild('HumanoidRootPart',5)if d2 then dW(d2,'EntityEspTagColor','EntityEspTags')end end)end end)
				elseif d_ then d_:Disconnect()d_=nil end
			end}))
		end
		ch.PlayerEsp:AddDivider'007n7 Clone'
		ch.PlayerEsp:AddToggle('CloneEspHighlight',bY('EntityEspHighlight',{Text='Highlight'}))
		ch.PlayerEsp:AddToggle('CloneEspBox',bY('EntityEspBox',{Text='Box'}))
		ch.PlayerEsp:AddToggle('CloneEspTag',bY('EntityEspTags',{Text='Tags'}))

		ci.AbilityObjectEsp=cp(ct,{Side='Right',Name='Object Esp'})
		ch.AbilityObjectEsp=ci.AbilityObjectEsp:AddTab'Objects'
		ch.AbilityObjectEspColors=ci.AbilityObjectEsp:AddTab'Colors'
		do
			ch.AbilityObjectEsp:AddDivider'Generators'
			local dY,dZ
			ch.AbilityObjectEsp:AddToggle('GeneratorEsp',bY('GeneratorEsp',{Text='Highlight',[n]=function(d_)
				if d_ then for d0,d1 in ipairs(cY.RoundGenerators)do dJ(d1,'GeneratorEspColor')end dY=C.__GeneratorCreated.Event:Connect(function(d0)dJ(d0,'GeneratorEspColor')end)elseif dY then dY=dY:Disconnect()end
			end}))
			local function d_(d0)
				c2(d0.Main,'GeneratorEspTagColor','GeneratorEspTags',{
					Text=function()
						local d1=dz(d0)and cY.GameState==1 and bK
						if d1 then local d2=dz(d0)return('%s \u{2022} %s\n%s'):format('Generator',d2>=100 and'Done'or(d2..'%'),bf[d0:GetAttribute'Puzzle']or'Unknown minigame')
						elseif dz(d0)then local d2=dz(d0)return('%s \u{2022} %s'):format('Generator',d2>=100 and'Done'or(d2..'%'))
						else return'Generator'end
					end,TextSize=10,Font=Enum.Font.RobotoMono
				},f(0,0,0))
			end
			ch.AbilityObjectEsp:AddToggle('GeneratorEspTags',bY('GeneratorEspTags',{Text='Tags',[n]=function(d0)
				if d0 then for d1,d2 in ipairs(cY.RoundGenerators)do d_(d2)end dZ=C.__GeneratorCreated.Event:Connect(function(d1)d_(d1)end)elseif dZ then dZ:Disconnect()dZ=nil end
			end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Items'
			local dY,dZ
			local function d_(d0)local d1=d0.Name=='BloxyCola'and'Bloxy Cola'or d0.Name c2(d0,'ItemEspTagColor','ItemEspTags',{Text=function()return d1 end,TextSize=10,Font=Enum.Font.RobotoMono},f(0,0,0))end
			ch.AbilityObjectEsp:AddToggle('ItemEsp',bY('ItemEsp',{Text='Highlight',[n]=function(d0)if d0 then for d1,d2 in ipairs(cY.Items)do dJ(d2,'ItemEspColor')end dY=C.__ItemCreated.Event:Connect(function(d1)dJ(d1,'ItemEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
			ch.AbilityObjectEsp:AddToggle('ItemEspTags',bY('ItemEspTags',{Text='Tags',[n]=function(d0)if d0 then for d1,d2 in ipairs(cY.Items)do d_(d2)end dZ=C.__ItemCreated.Event:Connect(d_)elseif dZ then dZ=dZ:Disconnect()end end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Jane Doe Quest'
			local dY
			ch.AbilityObjectEsp:AddToggle('JaneDoeQuestEsp',bY('JaneDoeQuestEsp',{Text='Tag Doc & Ring',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.QuestItems)do c2(d0,'JaneDoeQuestEspColor','JaneDoeQuestEsp',{Text=function()return'Quest Item'end},f(0,0,0))end dY=C.__QuestCreated.Event:Connect(function(d_)c2(d_,'JaneDoeQuestEspColor','JaneDoeQuestEsp',{Text=function()return'Quest Item'end},f(0,0,0))end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Subspace & Tripwire'
			local dY
			ch.AbilityObjectEsp:AddToggle('TaphEsp',bY('TaphEsp',{Text='Highlight',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.TaphDebris)do dJ(d0,'TaphEspColor')end dY=C.__TaphCreated.Event:Connect(function(d_)dJ(d_,'TaphEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			local dY
			ch.AbilityObjectEsp:AddToggle('TripmineRanges',bY('TripmineRanges',{Text='Trap ranges',[n]=function(dZ)
				if dZ then
					for d_,d0 in ipairs(cY.TaphDebris)do if d0:FindFirstChild'SubspaceBox'then dr(d0.SubspaceBox,a1.SubspaceRange,a1.SubspaceRange)end end
					dY=C.__TaphCreated.Event:Connect(function(d_)if d_:FindFirstChild'SubspaceBox'then dr(d_.SubspaceBox,a1.SubspaceRange,a1.SubspaceRange)end end)
				else if dY then dY=dY:Disconnect()end for d_=1,#cY.TaphDebris do a(function()cY.TaphDebris[d_].SubspaceBox.RANGEVIS:Destroy()end)end end
			end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Sentry & Dispenser'
			local dY
			ch.AbilityObjectEsp:AddToggle('BuildermanEsp',bY('BuildermanEsp',{Text='Highlight',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.BuildermanDebris)do dJ(d0,'BuildermanEspColor')end dY=C.__BuildermanCreated.Event:Connect(function(d_)dJ(d_,'BuildermanEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Digital Footprint'
			local dY
			ch.AbilityObjectEsp:AddToggle('JohnDoeEsp',bY('JohnDoeEsp',{Text='Highlight',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.DoeDebris)do dJ(d0,'JohnDoeEspColor')end dY=C.__DigitalFootprintCreated.Event:Connect(function(d_)dJ(d_,'JohnDoeEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Graffiti'
			local dY
			ch.AbilityObjectEsp:AddToggle('VeeronicaEsp',bY('VeeronicaEsp',{Text='Highlight',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.VeeDebris)do dJ(d0,'VeeronicaEspColor')end dY=C.__VeeCreated.Event:Connect(function(d_)dJ(d_,'VeeronicaEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Vine, Bulb & Golem'
			local dY
			ch.AbilityObjectEsp:AddToggle('AzureEsp',bY('AzureEsp',{Text='Highlight',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.AzureDebris)do dJ(d0,'AzureEspColor')end dY=C.__AzureCreated.Event:Connect(function(d_)dJ(d_,'AzureEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		do
			local dY
			local function dZ(d_)local d0,d1=((d_.Name=='GroundBulb'or d_.Name=='GroundBulbModel')and a8.ConstructConfigs.GroundBulb.Radius)or a8.ConstructConfigs.Vine.Radius,d_:WaitForChild('RootPart',5)if d1 and not d1:FindFirstChild'RANGEVIS'then dr(d1,d0,d0)end end
			ch.AbilityObjectEsp:AddToggle('AzureEspRange',bY('AzureEspRange',{Text='Trap ranges',[n]=function(d_)
				if d_ then for d0,d1 in ipairs(cY.AzureDebris)do l(dZ,d1)end dY=C.__AzureCreated.Event:Connect(dZ)
				else if dY then dY=dY:Disconnect()end for d0=1,#cY.AzureDebris do a(function()cY.AzureDebris[d0].RootPart.RANGEVIS:Destroy()end)end end
			end}))
		end
		do
			ch.AbilityObjectEsp:AddDivider'Gears'
			local dY
			ch.AbilityObjectEsp:AddToggle('GearsEsp',bY('GearsEsp',{Text='Gears Esp',[n]=function(dZ)if dZ then for d_,d0 in ipairs(cY.GearsDebris)do dJ(d0,'GearsEspColor')end dY=C.__GearCreated.Event:Connect(function(d_)dJ(d_,'GearsEspColor')end)elseif dY then dY=dY:Disconnect()end end}))
		end
		ch.AbilityObjectEsp:AddDivider'Projectiles'
		ch.AbilityObjectEsp:AddToggle('ProjectilesEsp',bY('ProjectilesEsp',{Text='Projectiles Esp'}))

		ch.AbilityObjectEspColors:AddLabel'Generator Color':AddColorPicker('GeneratorEspColor',b2('GeneratorEspColor',{Title='Generator Color',Default=f(115,58,255),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Generator Tag Color':AddColorPicker('GeneratorEspTagColor',b2('GeneratorEspTagColor',{Title='Generator Tag Color',Default=f(115,58,255)}))
		ch.PlayerEspColors:AddDivider'Box & Highlight'
		ch.PlayerEspColors:AddLabel'Killer Color':AddColorPicker('KillerEspColor',b2('KillerEspColor',{Title='Killer Color',Default=f(255,255,255),[n]=dI}))
		ch.PlayerEspColors:AddLabel'Survivor Color':AddColorPicker('SurvivorEspColor',b2('SurvivorEspColor',{Title='Survivor Color',Default=f(121,255,88),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Item Color':AddColorPicker('ItemEspColor',b2('ItemEspColor',{Title='Item Color',Default=f(0,255,255),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Item Tag Color':AddColorPicker('ItemEspTagColor',b2('ItemEspTagColor',{Title='Item Tag Color',Default=f(0,255,255)}))
		ch.AbilityObjectEspColors:AddLabel'Quest Color':AddColorPicker('JaneDoeQuestEspColor',b2('JaneDoeQuestEspColor',{Title='Quest Color',Default=f(186,119,52),[n]=dI}))
		ch.PlayerEspColors:AddLabel'Zombie/Minion Color':AddColorPicker('EntityEspColor',b2('EntityEspColor',{Title='Zombie/Minion Color',Default=f(255,159,0),[n]=dI}))
		ch.PlayerEspColors:AddLabel'007n7 Clone Color':AddColorPicker('CloneEspColor',b2('CloneEspColor',{Title='007n7 Clone Color',Default=f(157,255,0),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Taph Color':AddColorPicker('TaphEspColor',b2('TaphEspColor',{Title='Taph Color',Default=f(75,255,145),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Builderman Color':AddColorPicker('BuildermanEspColor',b2('BuildermanEspColor',{Title='Builderman Color',Default=f(157,255,0),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'John Doe Color':AddColorPicker('JohnDoeEspColor',b2('JohnDoeEspColor',{Title='John Doe Color',Default=f(255,0,0),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Veeronica Color':AddColorPicker('VeeronicaEspColor',b2('VeeronicaEspColor',{Title='Veeronica Color',Default=f(255,0,242),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Azure Color':AddColorPicker('AzureEspColor',b2('AzureEspColor',{Title='Azure Color',Default=f(255,0,0),[n]=dI}))
		ch.AbilityObjectEspColors:AddLabel'Gears Color':AddColorPicker('GearsEspColor',b2('GearsEspColor',{Title='Gears Color',Default=f(255,159,0),[n]=dI}))
		ch.PlayerEspColors:AddDivider'Tags'
		ch.PlayerEspColors:AddLabel'Killer Tag Color':AddColorPicker('KillerEspTagColor',b2('KillerEspTagColor',{Title='Killer Tag Color',Default=f(255,255,255)}))
		ch.PlayerEspColors:AddLabel'Survivor Tag Color':AddColorPicker('SurvivorEspTagColor',b2('SurvivorEspTagColor',{Title='Survivor Tag Color',Default=f(255,255,255)}))
		ch.PlayerEspColors:AddLabel'Zombie/Minion Tag Color':AddColorPicker('EntityEspTagColor',b2('EntityEspTagColor',{Title='Zombie/Minion Tag Color',Default=f(255,159,0)}))
		ch.PlayerEspColors:AddLabel'007n7 Clone Tag Color':AddColorPicker('CloneEspTagColor',b2('CloneEspTagColor',{Title='007n7 Clone Tag Color',Default=f(121,255,88)}))

		ch.EspSettings=co(ct,{Side='Right',Name='Esp Settings'})
		ch.EspSettings:AddButton{Text='Sync tag colors to Esp',Func=function()
			local dY={'KillerEsp','SurvivorEsp','EntityEsp','GeneratorEsp','CloneEsp'}
			for dZ=1,#dY do
				local d_,d0=bU.Options[`{dY[dZ]}TagColor`],bU.Options[`{dY[dZ]}Color`]
				b(function()bV.Call(d_,'SetValue',d0.Value)end,function(d1)bV.Notify{Title='Error',Content=`Failed to set tag of {dY[dZ]} due to {d1}`,Duration=6,Image='circle-x'}end)
			end
		end}
		ch.EspSettings:AddToggle('OutlineOnlyESP',bY('OutlineOnlyESP',{Text='Outlines only'}))
		ch.EspSettings:AddToggle('NoOutlineESP',bY('NoOutlineESP',{Text='No outlines'}))
		ch.EspSettings:AddToggle('EspShowItems',bY('EspShowItems',{Text='Show items',Default=true}))
		ch.EspSettings:AddToggle('EspShowDevice',bY('EspShowDevice',{Text='Show device',Default=true}))
		ch.EspSettings:AddToggle('EspShowHealth',bY('EspShowHealth',{Text='Show health',Default=true}))
		ch.EspSettings:AddToggle('EspStunImmunity',bY('EspStunImmunity',{Text='Show stun immunity',Default=true}))
		ch.EspSettings:AddSlider('OutlineWhiteness',bZ('OutlineWhiteness',{Text='Outline whiteness',Min=0,Max=100,Rounding=b3(5),Suffix='%',Default=55,Tooltip=[[Determines how much lighter the outline is compared to the main color of the highlight]]}))
		ch.EspSettings:AddSlider('OutlineTransparency',bZ('OutlineTransparency',{Text='Outline transparency',Min=0,Max=100,Rounding=b3(1),Suffix='%',Default=0}))
		ch.EspSettings:AddSlider('FillTransparency',bZ('FillTransparency',{Text='Fill transparency',Min=0,Max=100,Rounding=b3(1),Suffix='%',Default=75}))
		ch.EspSettings:AddDropdown('HealthBarStyle',b_('HealthBarStyle',{Text='HP Bar style',Values={'Percent','Number'},Default={'Percent'},Multi=false}))
		ch.EspSettings:AddButton{Text='Enable all Esp [LAG]',Func=function()
			local dY={'KillerEspHighlight','KillerEspBox','KillerEspTags','SurvivorEspHighlight','SurvivorEspBox','SurvivorEspTags','EntityEspHighlight','EntityEspBox','EntityEspTags','CloneEspHighlight','CloneEspBox','CloneEspTag','GeneratorEsp','ItemEsp','JaneDoeQuestEsp','TaphEsp','BuildermanEsp','JohnDoeEsp','VeeronicaEsp','AzureEsp','GearsEsp','TripmineRanges','AzureEspRange','ProjectilesEsp','GeneratorEspTags','ItemEspTags'}
			for dZ=1,#dY do local d_=bU.Toggles[dY[dZ]]if d_ and not d_.Value then bV.Call(d_,'SetValue',true)end end
		end}

		do
			local dY=m'Folder'
			dY.Name='LabelEspBB'
			dY.Parent=gethui()
			q.LabelEspBB=dY
			local function dZ(d_,d0)d_[d0].BB:Destroy()d_[d0]=d_[#d_]d_[#d_]=nil end
			local d_=false
			function SLE()
				if d_ then return end
				d_=true
				l(function()
					while d_ and not R do
						local d0,d1=c1,G.Enabled
						for d2=#d0,1,-1 do
							local d3=d0[d2]
							local d4,d5=d3.Object,b5[d3.Flag]
							local d6,d7=d4 and d4:FindFirstAncestorOfClass'Tool',d4 and d4.Parent
							local d8=not d7 or not d4:IsDescendantOf(d)or((d6 and d6:IsDescendantOf(bz))or(x:GetPlayerFromCharacter(d7)and not(d7:FindFirstChild'Humanoid'and d7.Humanoid.Health>0 and d7.Parent~=bB)))
							if d8 or not(d5 and d5.Value)then dZ(d0,d2)
							else
								local d9,ea=d3.BB,d3.Label
								if d9.Enabled~=d1 then d9.Enabled=d1 end
								if d1 then
									local eb=d3.Display and d3.Display.Text
									if eb then local ec,ed=a(eb,d4)if ec then if ea.Text~=ed then ea.Text=ed end else z('esp text failed',d4:GetFullName(),ed)end end
									local ec=b6[d3.ColorFlag].Value
									if d3.LastColor~=ec then ea.TextColor3=ec d3.LastColor=ec end
								end
							end
						end
						bD(0.1)
					end
				end)
			end
			function STLE()d_=false for d0=#c1,1,-1 do c1[d0].BB:Destroy()c1[d0]=nil end end
			local d0={'Shedletsky','TwoTime','Guest1337','Chance','JaneDoe'}
			local function d1()local d2=0 for d3,d4 in ipairs(cY.Survivors)do if table.find(d0,d4.Name)then d2=d2+3 end end return d2 end
			dW=function(d2,d3,d4)
				local d6,d5=(d2.Parent)
				if not d6 then return end
				local d7=d6.Name
				if d7=='PizzaDeliveryRig'then d7='Minion'elseif d7=='1x1x1x1Zombie'then d7='Zombie'elseif d7=='JohnDoe'then d7='John Doe'elseif d7=='Sixer'then d7='Guest 666'end
				c2(d2,d3,d4,{Text=function()
					local d8,d9=cY.GameState==1 and bK,''
					local sd,inv=d6:GetAttribute'StunnedDisabled',d6:GetAttribute'Invincible'
					if sd==1 or sd==true or inv==1 or inv==true then
						local ea=d:GetServerTimeNow()
						d5=d5 or ea
						local eb=d6:GetAttribute'LastStunTime'
						local ec=eb and((8+d1())-(ea-d5))
						if ec and ec<=0 then d5=nil else d9=' <font color="rgb(255,255,0)">[IMMUNE'..(ec and ec>0 and string.format(' %.1fs',ec)or'')..']</font>'end
					else d5=nil end
					if not b5.EspStunImmunity.Value then d9=''end
					if d8 then return('%s \u{2022} %dm%s%s'):format(d7,math.floor((d2.Position-d8.Position).magnitude/3.57),(' \u{2022} %dHP'):format(d6.Humanoid.Health),d9)
					else return('%s%s%s'):format(d7,(' \u{2022} %dHP'):format(d6.Humanoid.Health),d9)end
				end,TextSize=15,Font=Enum.Font.Gotham,f(0,0,0),Offset=d7~='Guest 666'and 5.5},f(0,0,0))
			end
			do
				local function trackStun(eq)
					local ez
					local eA=eq:GetAttributeChangedSignal'Stunned':Connect(function()
						if eq:GetAttribute'Stunned'then
							ez=d:GetServerTimeNow()-y:GetNetworkPing()
						elseif ez then
							eq:SetAttribute('LastStunTime',d:GetServerTimeNow()-ez)
						end
					end)
					local eB=eq:GetAttributeChangedSignal'StunnedDisabled':Connect(function()
						local v=eq:GetAttribute'StunnedDisabled'
						if not v or v==0 then eq:SetAttribute('LastStunTime',nil)end
					end)
					eq:GetPropertyChangedSignal'Parent':Once(function()
						eA:Disconnect()eB:Disconnect()eA,eB=nil,nil
					end)
				end
				for _,et in ipairs(cY.Killers)do l(trackStun,et)end
				D(C.__KillerCreated.Event,function(es)l(trackStun,es)end)
			end
			dX=function(d2,d3,d4)
				local d5=d2.Parent
				if not d5 then return end
				local d6=d5.Name
				if d6=='007n7'and d5:GetAttribute'clone'then d6='Clone'elseif d6=='JaneDoe'then d6='Jane Doe'elseif d6=='TwoTime'then d6='Two Time'end
				c2(d2,d3,d4,{Text=function()
					local d7=bJ and cY.GameState==1 and bK
					if d7 then return('%s \u{2022} %dm%s'):format(d6,math.floor((d2.Position-d7.Position).magnitude/3.57),(' \u{2022} %dHP'):format(d5.Humanoid.Health))
					else return('%s%s'):format(d6,(' \u{2022} %dHP'):format(d5.Humanoid.Health))end
				end,TextSize=15,Font=Enum.Font.Gotham,f(0,0,0),Offset=5.5},f(0,0,0))
			end
		end

		-- Guest Block Tracker (for Autoblock)
		local d6=false
		if cY.__unpackBufferForTable then
			D(aq.RemoteEvent.OnClientEvent,function(...)
				if(R)then return end
				local eb=cY.__unpackBufferForTable{...}
				if h(eb,1)=='UseActorAbility'then
					local ec=h(eb,2)
					local ed=h(ec,1)
					if bJ.Name=='Guest1337'then
						l(function()
							if ed:find'Charge'then i(cY,'LastGuestAbility',math.huge)repeat bD()until not cY.IsCharging return i(cY,'LastGuestAbility',tick())
							elseif ed:find'Block'then d6=true repeat bD()until not bJ or not bJ:FindFirstChild'QueryHitbox'or bJ.QueryHitbox.Size.X==3 d6=false
							elseif ed:find'Punch'then return i(cY,'LastGuestAbility',tick()+(1.5+y:GetNetworkPing()))end
						end)
					end
				end
			end)
		end

		-- Player Tab (ONLY CFrame boost + settings, Hitbox push + settings, Auto unsprint, Togglable sprint)
		ci.CharGlobal=cp(cA,{Side='Left',Name='Character'})
		ch.CharGlobal=ci.CharGlobal:AddTab'Character'
		ch.CharGlobalSettings=ci.CharGlobal:AddTab'Settings'
		ch.CharGlobal:AddToggle('SmallSpeedBoost',bY('SmallSpeedBoost',{Text='CFrame boost',[n]=function(d8)
			if d8 then
				cM.add('SpeedBoost',function(d9,ea)
					local eb=ea and ea:FindFirstChild'HumanoidRootPart'and ea:FindFirstChild'Humanoid'
					if(cY.GameState==1 and eb and ea.HumanoidRootPart.Velocity.Magnitude>1)then
						ea:TranslateBy(eb.MoveDirection*(bU.Options.SpeedBoostPercent and(b6.SpeedBoostPercent.Value/10)or 7)*d9)
					end
				end)
			else cM.disconnect'SpeedBoost'end
		end}))
		ch.CharGlobalSettings:AddSlider('SpeedBoostPercent',bZ('SpeedBoostPercent',{Text='Boost percent',Min=10,Max=70,Rounding=b3(1),Suffix='%',Default=70}))

		ch.HitboxPush=co(cA,{Side='Left',Name='Hitbox push'})
		ch.HitboxPush:AddToggle('HitboxPush',bY('HitboxPush',{Text='Hitbox push',Tooltip=[[Use if you're laggy (ONLY if you're laggy) Pushes your server position so that you have fair hitboxes. Enable collision hitboxes in settings to see the affect in action]]}))
		ch.HitboxPush:AddSlider('PingDivisor',bZ('PingDivisor',{Text='Ping divisor',Min=0,Max=1400,Rounding=b3(100),Default=300}))
		ch.HitboxPush:AddSlider('MaxOffset',bZ('MaxOffset',{Text='Max offset',Min=0,Max=20,Rounding=b3(0.1),Default=8}))

		ch.SlowdownSprinting=co(cA,{Side='Right',Name='Slowdown & sprinting'})
		ch.SlowdownSprinting:AddToggle('AutoUnsprint',bY('AutoUnsprint',{Text='Auto unsprint',[n]=function(el)
			if el then
				cM.add('AutoUnsprint',function(em,en)
					if not en then return bO:FireConnection('DisableSprinting','AutoUnsprint',false)end
					if not cY.InfiniteStam and not cY.IsSkating then
						if ax.Stamina<=1 then bO:FireConnection('DisableSprinting','AutoUnsprint',true)cY:Sprint(false)
						else bO:FireConnection('DisableSprinting','AutoUnsprint',false)end
					else bO:FireConnection('DisableSprinting','AutoUnsprint',false)end
				end)
			else cM.disconnect'AutoUnsprint'bO:FireConnection('DisableSprinting','AutoUnsprint',false)end
		end,Tooltip=[[Unsprints at 1 stamina to avoid the penalty. Does nothing if infinite stamina is enabled]]}))
		ch.SlowdownSprinting:AddToggle('ToggleSprintPC',bY('ToggleSprintPC',{Text='Togglable sprint',Tooltip=[[Allows you to toggle sprint on/off instead of holding, For PC/Console users]]}))

		-- Character Attribute Tracker (for AntiSlowOnLanding)
		local function ed(ee)
			if not ee then return end
			ee:GetAttributeChangedSignal'NoFallSlow':Connect(function()if b5.AntiSlowOnLanding.Value then ee:SetAttribute('NoFallSlow',true)end end)
			if b5.AntiSlowOnLanding.Value then ee:SetAttribute('NoFallSlow',true)end
		end
		ed(bJ)
		D(bM.Event,ed)

		-- Autoblock Tab
		ci.AutoBlock=cp(cz,{Side='Left',Name='Auto Blocks'})
		ch.AutoBlock=ci.AutoBlock:AddTab'Guest'
		do
			local function ee(ef,eg,eh,ei)local ej=eg.Unit:Dot((eh-ef).Unit)return ej>=ei end
			local function ef(eg,eh,ei,ej)
				local ek=eg.Position-eh.Position
				local el=ek.Magnitude
				if el>30 then return false end
				local em,en=eh.CFrame.LookVector,ek.Unit
				local eo,ep=em:Dot(en),math.abs(eh.CFrame.RightVector:Dot(en))
				return eo>(ei or 0.7)and ep<(ej or 0.4)
			end
			local function eg(eh)
				if cY.GameState~=1 then return end
				if(eh and eh:GetAttribute'VoidRushState'=='Dashing')then
					local ei,ej=bK,eh:FindFirstChild'HumanoidRootPart'
					if b5.QueryAutoblock.Value then ei=bJ.QueryHitbox end
					if(ej and ei)then return ef(ei,ej),eh end
				end
			end
			local function eh(ei)
				if(cY.GameState~=1)then return end
				local ej=bK
				if(not ej)then return end
				local ek=ei and ei:FindFirstChild'HumanoidRootPart'
				local el=ek
				if(not ek)then return end
				if b5.QueryAutoblock.Value then ej=bJ:FindFirstChild'QueryHitbox'end
				if(not ek or not ej)then return end
				if(ei and cY.UsingWalkspeedOverride and ei.Name=='c00lkidd'and(ek.Position-ej.Position).magnitude<=30)then
					if ef(ej,ek)then return true,ei
					else
						local em=el:FindFirstChild'LinearVelocity'
						local en=em and em.LineDirection
						if en then return ee(ek.Position,en,ej.Position,0.906),ei end
					end
				end
			end
			cM.add('NoliCoolkidDetector',function()
				if(b5.AutoBlockToggle.Value)then
					for ei,ej in ipairs(cY.Killers)do
						if ej.Name=='Noli'and b5.AutoBlockVoidRush.Value then
							local ek,el=eg(ej)
							if(ek and el)and dk'Block'then bO:FireServerConnection('UseActorAbility','REMOTE_EVENT','Block')end
						elseif ej.Name=='c00lkidd'and b5.AutoBlockOverride.Value then
							local ek,el=eh(ej)
							if(ek and el)and dk'Block'then bO:FireServerConnection('UseActorAbility','REMOTE_EVENT','Block')end
						end
					end
				end
			end)
		end

		do
			local ee,ef,eg,eh=f(255,60,60),f(60,255,90),{width=0,length=0,offset=0,radius=0},{}
			local function ei(ej)
				local ek,el=ej.HumanoidRootPart,ej:FindFirstChildOfClass'Humanoid'
				local em=(el and el.HipHeight or 2)+ek.Size.Y/2
				return ek,ek.CFrame*CFrame.new(0,-em+0.05,0)
			end
			local function ej(ek)local el=eh[ek]if el and el.folder then el.folder:Destroy()end eh[ek]=nil end
			local function ek()for el in pairs(eh)do ej(el)end end
			local function el(em,en)
				local eo,ep=em.CFrame,em.Size/2
				for eq=-3,3 do for er=-3,3 do if en(eo:PointToWorldSpace(Vector3.new(eq/3*ep.X,0,er/3*ep.Z)))then return true end end end
				return false
			end
			local function em(en,eo)local ep,eq,er=en.Size.Y/2,en.Position.Y,eo.Position.Y return eq+ep>=er and eq-ep<=er+en.Size.Y end
			local function en(eo,ep)
				if not em(eo,ep)then return false end
				local eq,er=eg.width/2,eg.length/2
				return el(eo,function(es)local et=ep:PointToObjectSpace(es)return math.abs(et.X)/eq+math.abs(et.Z)/er<=1 end)
			end
			local function eo(ep,eq)
				if not em(ep,eq)then return false end
				local er,es=ep.Size/2,ep.CFrame:PointToObjectSpace(eq.Position)
				local et=ep.CFrame:PointToWorldSpace(Vector3.new(math.clamp(es.X,-er.X,er.X),es.Y,math.clamp(es.Z,-er.Z,er.Z)))
				local eu=eq:PointToObjectSpace(et)
				return Vector2.new(eu.X,eu.Z).Magnitude<=eg.radius
			end
			local function ep(eq)
				ej(eq)
				local er,es=ei(eq)
				local et,eu=es*CFrame.new(0,0,-eg.offset),{cone={},circle={},hrp=er,built={}}
				eh[eq]=eu
				for ev,ew in pairs(eg)do eu.built[ev]=ew end
				eu.folder=m'Folder'eu.folder.Name='ConeVisual'eu.folder.Parent=d
				local function ev(ew,ex,ey,ez,eA)
					local eB=m'Part'
					eB.Shape=ex eB.Size=ey eB.CFrame=ez eB.CanCollide,eB.CanQuery,eB.CanTouch=false,false,false
					eB.Massless=true eB.Material=Enum.Material.SmoothPlastic eB.Color=ee eB.Transparency=eA eB.CastShadow=false eB.Parent=eu.folder
					local eC=m'WeldConstraint'eC.Part0,eC.Part1=er,eB eC.Parent=eB
					table.insert(ew,eB)
				end
				ev(eu.circle,Enum.PartType.Cylinder,Vector3.new(0.05,eg.radius*2,eg.radius*2),es*CFrame.Angles(0,0,math.rad(90)),0.6)
				local ew,ex=eg.width/2,eg.length/2
				local ey={et*Vector3.new(0,0,-ex),et*Vector3.new(ew,0,0),et*Vector3.new(0,0,ex),et*Vector3.new(-ew,0,0)}
				for ez=1,4 do
					local eA,eB=ey[ez],ey[ez%4+1]
					ev(eu.cone,Enum.PartType.Block,Vector3.new(0.25,0.1,(eA-eB).Magnitude),CFrame.lookAt((eA+eB)/2,eB),0.35)
					ev(eu.cone,Enum.PartType.Ball,Vector3.new(0.8,0.8,0.8),CFrame.new(eA),0.25)
				end
				return eu
			end
			local function eq(er)
				eg.width=b6.ConeWidth.Value eg.length=b6.ConeLength.Value eg.offset=b6.ConeOffset.Value eg.radius=b6.CircleRadius.Value
				local es=er and er:FindFirstChild'HumanoidRootPart'
				if not es then if er then ej(er)end return nil end
				local et=eh[er]
				if not et or et.hrp~=es or not et.folder.Parent or et.built.width~=eg.width or et.built.length~=eg.length or et.built.offset~=eg.offset or et.built.radius~=eg.radius then et=ep(er)end
				return et
			end
			local function er(es,et)for eu,ev in ipairs(es)do ev.Color=et end end
			local function es(et,eu,ev)for ew=1,#et.cone do et.cone[ew].Transparency=eu end et.circle[1].Transparency=ev end

			ch.AutoBlock:AddToggle('AutoBlockToggle',bY('AutoBlockToggle',{Text='Auto block',[n]=function(et)
				if et then
					cM.add('AutoBlockHitbox',function(eu,ev)
						a(function()
							j(8)
							local ew,ex,ey,ez,eA=ev and(b5.QueryAutoblock.Value and ev:FindFirstChild'QueryHitbox'or ev:FindFirstChild'HumanoidRootPart')or nil,b6.AutoBlockMethod.Value=='Diamond',tostring(ev)=='Guest1337',false,{}
							for eB,eC in ipairs(cY.Killers)do eA[eC]=true end
							for eB in pairs(eh)do if not ex or not eA[eB]then ej(eB)end end
							for eB,eC in ipairs(cY.Killers)do
								local eD=eC and eC:FindFirstChild'HumanoidRootPart'
								if ex then
									local eE=eq(eC)
									if not eE then continue end
									if not eD or not ew or cY.GameState~=1 or not ey then es(eE,1,1)continue end
									if b5.ConeVisualizerShow.Value then es(eE,0.25,0.35)else es(eE,1,1)end
									local eF,eG=ei(eC)
									local eH,eI=eG*CFrame.new(0,0,-eg.offset),bQ(eC,ev)
									local eJ,eK=eI and en(ew,eH),eI and eo(ew,eG)
									er(eE.cone,eJ and ef or ee)
									er(eE.circle,eK and ef or ee)
									if eJ or eK then ez=true end
									continue
								end
								local eE=eC~=nil and ey and b5.AutoBlockVisualizer.Value and cY.GameState==1
								dP.Transparency=eE and 0.8 or 1
								if not eC or not ey then continue end
								local eF=cY.AttackHitboxes[eC.Name].offset
								if eD and ew then
									local eG,eH,eI,eJ=b6.VisualizerFront.Value+((b6.VisualizerFrontPlus.Value*(eC.Humanoid:GetMoveVelocity().magnitude/eC.Humanoid.WalkSpeed))or 0),b6.VisualizerWidth.Value,b6.VisualizerWidth.Value,b6.VisualizerBack.Value
									dP.CFrame=(eD.CFrame*CFrame.new((eI-eH)/2,0,-(eG-eJ)/2)):ToWorldSpace(CFrame.new(-eF))
									dP.Size=Vector3.new(eH+eI,10,eG+eJ)
								else dP.CFrame=CFrame.new(99999,99999999,9999)continue end
								local eG,eH=a(function()return bQ(eC,ev)and bP(dP,ew)end)
								if eG and eH then ez=true end
							end
							if ex then dP.Transparency=1 else dP.Color=ez and b6.VisualizerInColor.Value or b6.VisualizerOutColor.Value end
							dP:SetAttribute('in',ez)
						end)
					end)
				else cM.disconnect'AutoBlockHitbox'ek()dP.Transparency=1 end
			end}))
			if not bF and ad.KeyboardEnabled then
				ch.AutoBlock:AddLabel'Auto block keybind':AddKeyPicker('AutoBlockKeybind',b0('AutoBlockKeybind',{Mode='Press',Default='V',Text='Auto block (Guest)',[n]=function()
					if bF or not ad.KeyboardEnabled then return end
					local t=b5.AutoBlockToggle
					bV.Call(t,'SetValue',not t.Value)
				end}))
			end
		end

		ch.AutoBlock:AddToggle('AutoBlockPunch',bY('AutoBlockPunch',{Text='Auto punch',Default=true}))
		ch.AutoBlock:AddToggle('AntiBait',bY('AntiBait',{Text='Hitbox shake',Tooltip=[[This feature teleports your character to the killer to get parries]]}))
		ch.AutoBlock:AddToggle('HitboxDragTech',bY('HitboxDragTech',{Text='Hitbox drag tech',Default=true,Tooltip=[[Walks into the killer's old attack hitboxes to get a free parry]]}))
		local ee=ch.AutoBlock:AddLabel{Text='Ping: 0ms',DoesWrap=true}
		l(function()
			while bD()and not R do
				local ef,eg=_.PerformanceStats.Ping:GetValue(),''
				if ef<=40 then eg='Best'elseif ef<=70 then eg='Good'elseif ef<=100 then eg='Decent'else eg='Bad, try finding a new server'end
				bV.Call(ee,'SetText',`Your ping is {string.format('%.2f',ef/1000)}s ({eg})`)
			end
		end)

		function makedefaultngsettings(ef,eg)
			eg:AddSlider(ef..'Range',bZ(ef..'Range',{Text='Detection range',Min=4,Max=12,Rounding=b3(1),Default=10}))
			eg:AddToggle(ef..'FaceCheck',bY(ef..'FaceCheck',{Text='Face check'}))
			eg:AddToggle(ef..'HitboxCheck',bY(ef..'HitboxCheck',{Text='Hitbox check',Default=true}))
		end
		ch.AutoClone=ci.AutoBlock:AddTab'007N7'
		ch.AutoClone:AddToggle('AutoCloneToggle',bY('AutoCloneToggle',{Text='Auto clone',Tooltip=[[Uses 007n7's clone ability when killer hits you to make the killer's attack hit the clone instead of you]]}))
		makedefaultngsettings('N7',ch.AutoClone)

		ch.AutoRagingPace=ci.AutoBlock:AddTab'Slasher'
		ch.AutoRagingPace:AddToggle('AutoParryToggle',bY('AutoParryToggle',{Text='Auto raging pace',Tooltip=[[Uses slasher's raging pace ability when it detects shedletsky slash, jane doe axe, two time backstab, or guest1337 punch to parry them and avoid stun]]}))
		makedefaultngsettings('RagingPace',ch.AutoRagingPace)

		ch.Auto404=ci.AutoBlock:AddTab'John Doe'
		ch.Auto404:AddToggle('AutoUse404Error',bY('AutoUse404Error',{Text='Auto 404 Error'}))
		makedefaultngsettings('JohnDoe',ch.Auto404)

		ci.ABHitboxSettings=cp(cz,{Side='Left',Name='Hitbox settings'})
		ch.ConeSettings=ci.ABHitboxSettings:AddTab'Diamond'
		ch.ConeSettings:AddToggle('ConeVisualizerShow',bY('ConeVisualizerShow',{Text='Show diamond',Default=true}))
		ch.ConeSettings:AddSlider('ConeWidth',bZ('ConeWidth',{Text='Width',Min=1,Max=30,Rounding=b3(0.5),Default=16}))
		ch.ConeSettings:AddSlider('ConeLength',bZ('ConeLength',{Text='Length',Min=0,Max=40,Rounding=b3(0.5),Default=17}))
		ch.ConeSettings:AddSlider('ConeOffset',bZ('ConeOffset',{Text='Offset Z',Min=-20,Max=20,Rounding=b3(0.5),Default=6}))
		ch.ConeSettings:AddSlider('CircleRadius',bZ('CircleRadius',{Text='Circle R',Min=0,Max=10,Rounding=b3(0.5),Default=4}))

		ch.PartSettings=ci.ABHitboxSettings:AddTab'Part'
		ch.PartSettings:AddToggle('AutoBlockVisualizer',bY('AutoBlockVisualizer',{Text='Show hitbox',Default=true}))
		ch.PartSettings:AddSlider('VisualizerWidth',bZ('VisualizerWidth',{Text='Width',Min=0,Max=9,Rounding=b3(1),Default=5}))
		ch.PartSettings:AddSlider('VisualizerFront',bZ('VisualizerFront',{Text='Front length',Min=0,Max=18,Rounding=b3(1),Default=17}))
		ch.PartSettings:AddSlider('VisualizerBack',bZ('VisualizerBack',{Text='Back length',Min=-5,Max=11,Rounding=b3(1),Default=5}))
		ch.PartSettings:AddSlider('VisualizerFrontPlus',bZ('VisualizerFrontPlus',{Text='Z-Expansion',Min=0,Max=9,Rounding=b3(1),Default=0,Tooltip='Adds length to front when the killer is moving'}))
		ch.PartSettings:AddLabel'Color (In hitbox)':AddColorPicker('VisualizerInColor',b2('VisualizerInColor',{Title='Color (In hitbox)',Default=f(0,255,0)}))
		ch.PartSettings:AddLabel'Color (Not in hitbox)':AddColorPicker('VisualizerOutColor',b2('VisualizerOutColor',{Title='Color (Not in hitbox)',Default=f(255,0,0)}))

		ch.AutoblockSettings=co(cz,{Side='Right',Name='Settings'})
		ch.AutoblockSettings:AddDropdown('AutoBlockMethod',b_('AutoBlockMethod',{Text='Detection mode',Values={'Diamond','Part'},Default={'Diamond'}}))
		ch.AutoblockSettings:AddToggle('DetectSlasherSounds',bY('DetectSlasherSounds',{Text='Detect slasher sounds',Default=true,Tooltip=[[Enabling this will cause Behead to be detected as an M1, this is a flaw with Slasher using identical IDs]]}))
		ch.AutoblockSettings:AddToggle('MatchWindupAndLinger',bY('MatchWindupAndLinger',{Text='Match windup and linger times',Default=true}))
		ch.AutoblockSettings:AddToggle('AutoBlockImmunityCheck',bY('AutoBlockImmunityCheck',{Text='Stun immunity check',Default=true}))
		ch.AutoblockSettings:AddDropdown('AutoBlockAims',b_('AutoBlockAims',{Text='Aim on',Values={'Block','Punch'},Default={'Block','Punch'},Multi=true,AllowNull=true}))
		ch.AutoblockSettings:AddSlider('AutoBlockMS',bZ('AutoBlockMS',{Text='Block delay (ALL AB)',Min=0,Max=300,Rounding=b3(1),Suffix='ms',Default=0}))
		ch.AutoblockSettings:AddSlider('AutoPunchMS',bZ('AutoPunchMS',{Text='Punch delay',Min=0,Max=600,Rounding=b3(1),Suffix='ms',Default=0}))
		ch.AutoblockSettings:AddToggle('AutoBlockSounds',bY('AutoBlockSounds',{Text='Sound detection',Default=true,Tooltip=[[Sounds replicate before animations do, which offers a faster detection and can easily block coolkidd M1 and more]]}))
		ch.AutoblockSettings:AddToggle('QueryAutoblock',bY('QueryAutoblock',{Text='Query based detection',Default=true,Tooltip=[[Detects wether to block based on your server position instead of client position. Also provides the most accurate is-in-part detection]]}))
		ch.AutoblockSettings:AddToggle('AutoBlockVoidRush',bY('AutoBlockVoidRush',{Text='Block void rush'}))
		ch.AutoblockSettings:AddToggle('AutoBlockOverride',bY('AutoBlockOverride',{Text='Block walkspeed override'}))
		ch.AutoblockSettings:AddToggle('AutoParrySprint',bY('AutoParrySprint',{Text='Enable sprint when block/punch',Default=true}))
		ch.AutoblockSettings:AddToggle('AutoBlockNotifications',bY('AutoBlockNotifications',{Text='Notifications',Default=true}))

		ch.Preview=co(cz,{Side='Right',Name='Visualizer'})
		do
			local ef,eg,eh,ei,ej,ek
			local function el(em)
				local en=m'Model'en.Name='Noob'
				for eo,ep in ipairs{{'Head',Vector3.new(2,1,1),Vector3.new(0,4.5,0),f(245,205,48)},{'Torso',Vector3.new(2,2,1),Vector3.new(0,3,0),em and f(212,0,0)or f(13,105,172)},{'Left Arm',Vector3.new(1,2,1),Vector3.new(-1.5,3,0),f(245,205,48)},{'Right Arm',Vector3.new(1,2,1),Vector3.new(1.5,3,0),f(245,205,48)},{'Left Leg',Vector3.new(1,2,1),Vector3.new(-0.5,1,0),f(75,151,75)},{'Right Leg',Vector3.new(1,2,1),Vector3.new(0.5,1,0),f(75,151,75)}}do
					local eq=m'Part'eq.Name,eq.Size,eq.Position,eq.Color=ep[1],ep[2],ep[3],ep[4]eq.Anchored=true eq.TopSurface,eq.BottomSurface=Enum.SurfaceType.Smooth,Enum.SurfaceType.Smooth eq.Parent=en
				end
				m('SpecialMesh',en.Head).MeshType=Enum.MeshType.Head
				local eo=m'Decal'eo.Texture='rbxasset://textures/face.png'eo.Face=Enum.NormalId.Front eo.Parent=en.Head
				return en
			end
			local function em(en,eo,ep,eq,er)
				local es=m'Part'es.Shape,es.Size,es.CFrame,es.Color,es.Transparency=en,eo,ep,eq,er
				es.Anchored,es.CastShadow=true,false es.CanCollide,es.CanQuery,es.CanTouch=false,false,false es.Material=Enum.Material.SmoothPlastic es.Parent=eh
			end
			local function en()
				local eo=b6
				local ep=eo.AutoBlockMethod.Value
				local eq=table.concat{tostring(ep),eo.ConeWidth.Value,eo.ConeLength.Value,eo.ConeOffset.Value,eo.CircleRadius.Value,eo.VisualizerWidth.Value,eo.VisualizerFront.Value,eo.VisualizerBack.Value,tostring(eo.VisualizerOutColor.Value)}
				if eq==ek then return end
				ek=eq
				eh:ClearAllChildren()
				local er=CFrame.new(0,0.05,0)
				if ep=='Diamond'then
					local es,et,eu,ev,ew=f(255,60,60),eo.CircleRadius.Value,er*CFrame.new(0,0,-eo.ConeOffset.Value),eo.ConeWidth.Value/2,eo.ConeLength.Value/2
					em(Enum.PartType.Cylinder,Vector3.new(0.05,et*2,et*2),er*CFrame.Angles(0,0,math.rad(90)),es,0.6)
					local ex={eu*Vector3.new(0,0,-ew),eu*Vector3.new(ev,0,0),eu*Vector3.new(0,0,ew),eu*Vector3.new(-ev,0,0)}
					for ey,ez in ipairs(ex)do
						local eA=ex[ey%4+1]
						local eB=(ez-eA).Magnitude
						if eB>0 then em(Enum.PartType.Block,Vector3.new(0.25,0.1,eB),CFrame.lookAt((ez+eA)/2,eA),es,0.35)end
						em(Enum.PartType.Ball,Vector3.new(0.8,0.8,0.8),CFrame.new(ez),es,0.25)
					end
				else
					local es,et=eo.VisualizerFront.Value,eo.VisualizerBack.Value
					em(Enum.PartType.Block,Vector3.new(eo.VisualizerWidth.Value*2,10,math.max(es+et,0.1)),er*CFrame.new(0,5,-(es-et)/2),eo.VisualizerOutColor.Value,0.8)
				end
			end
			local function eo()
				local ep=el(true)ep:SetAttribute('HitboxPreviewRig',true)
				local eq=el()eq:SetAttribute('HitboxPreviewTarget',true)
				eg=m'WorldModel'ep.Parent,eq.Parent=eg,eg
				ef=ch.Preview:AddViewport('HitboxPreview',{Object=eg,Camera=m'Camera',Interactive=true,AutoFocus=true,Height=220})
				for er,es in ipairs(bU.ScreenGui:GetDescendants())do
					if es:IsA'ViewportFrame'and es.WorldModel then
						for et,eu in ipairs(es.WorldModel:GetChildren())do
							if eu:IsA'Model'then
								if eu:GetAttribute'HitboxPreviewRig'then ei=eu end
								if eu:GetAttribute'HitboxPreviewTarget'then ej=eu end
							end
						end
					end
				end
				if not ei then return z'[preview] displayed model not found'end
				for er,es in ipairs{ei,ej}do es.PrimaryPart=nil es.WorldPivot=CFrame.new()local et,eu=es:GetBoundingBox()es.WorldPivot=CFrame.new(et.X,et.Y-eu.Y/2,et.Z)end
				ei:PivotTo(CFrame.new())eh=m'Folder'eh.Parent=ei
				return true
			end
			local function ep()
				cM.disconnect'HitboxPreview'
				if ef then ef:Destroy()end
				if eg then eg:Destroy()end
				ef,eg,eh,ei,ej,ek=nil
			end
			ch.Preview:AddToggle('HitboxPreviewToggle',bY('HitboxPreviewToggle',{Text='Show preview',Tooltip='Live cone/part preview on example characters',[n]=function(eq)
				if not eq then return ep()end
				if not eo()then return b5.HitboxPreviewToggle:SetValue(false)end
				l(function()
					while ef and eh do
						local er,es=a(en)
						if not er then z('[preview] draw:',es)end
						if ej then ej:PivotTo(CFrame.new(b6.PreviewTargetX.Value,0,-b6.PreviewTargetZ.Value)*CFrame.Angles(0,math.pi,0))end
						X.RenderStepped:Wait()
					end
				end)
			end}))
			ch.Preview:AddSlider('PreviewTargetX',bZ('PreviewTargetX',{Text='Target position X',Min=-15,Max=15,Default=0,Rounding=b3(0.5)}))
			ch.Preview:AddSlider('PreviewTargetZ',bZ('PreviewTargetZ',{Text='Target position Z',Min=0,Max=40,Default=10,Rounding=b3(0.5)}))
			ch.Preview:AddLabel{Text='Red is killer',DoesWrap=true}
		end

		local eg=0
		local function eh(ei,ej,ek,el,em)
			b(function()
				if(ei:GetAttribute'Invincible'==1)then return end
				if(b5.AutoBlockImmunityCheck.Value and ei:GetAttribute'StunnedDisabled'==1)then return end
				if(tick()-cY.LastGuestAbility<=2)then return end
				if(cY.IsCharging)then return end
				local en,eo=dP:GetAttribute'in',b5.HitboxDragTech.Value and dP:GetAttribute'in'
				if eo then aD:Disable()A'disabled controls'end
				local ep=Random.new()
				if en or eo then
					if dk'Block'then
						local eq,er,es,et,eu=cY.Metas.AttackIdToWindup[ek]or 0,cY.Metas.AttackidToLinger[ek]or 0,bJ.HumanoidRootPart,bJ.Humanoid,ei.HumanoidRootPart.Position
						if not b5.MatchWindupAndLinger.Value then eq=0.2 er=0 end
						eq=math.max(eq-y:GetNetworkPing(),0)
						er=er+y:GetNetworkPing()
						local ev,ew=(cY.HitboxesDuration+eq+er)
						if b6.AutoBlockMS.Value>0 then bD(b6.AutoBlockMS.Value/1000)end
						l(function()
							local ex=tick()
							bO:FireServerConnection('UseActorAbility','REMOTE_EVENT','Block')
							z('fired block',tick(),tick()-ex)
							el=tick()
							repeat bD()until d6
							A('[autoblock] took',tick()-el,'to block')
						end)
						local ex=ay.Enabled
						l(function()
							local ey=tick()
							repeat
								b(function()
									j(8)
									eu=ei.HumanoidRootPart.Position
									if(b5.AntiBait.Value or eo)and tick()-ey<=(cY.HitboxesDuration+0.2)then
										if(b5.AntiBait.Value)then
											local eA,eB=es.Position,eu
											cY.SpoofedVelocity=(cY.AttackHitboxes:CalculateVelocity(eA,eB)*1.25)+Vector3.new(ep:NextNumber(-1.5,1.5),0,ep:NextNumber(-1.5,1.5))
										else
											cY.SpoofedVelocity=nil
											local eA=(es.Position-eu).unit
											if b5.AutoParrySprint.Value and(ax.Stamina>0 and ax.CanSprint and ax.BindsEnabled and not ax.IsSprinting)then cY:Sprint(true)end
											et:Move(-eA,false)
										end
									end
								end,function(ez)z('error in hdt:',ez)cY.SpoofedVelocity=nil aD:Enable()end)
								bD()
							until tick()-ey>=ev or ew
							cY.SpoofedVelocity=nil
							if(tick()-ey>=ev)then d6=false z'Block unsuccessful'aD:Enable()end
							if ew then return end
						end)
						local ey,ez,eA,eB,eC,eD
						b(function()
							j(2)
							eD=bJ:GetAttribute'SkinName'
							if eD==''then eD=nil end
							ey=Q(au.Guest1337.Config)
							ez=eD and Q(at.Guest1337[eD].Config)or ey
							eA=b6.AutoBlockAims.Value
							eB=eA.Block
							eC=eA.Punch
						end,function(eE)z('error with auto-block variable stuff:',eE)end)
						b(function()
							j(8)
							local eE=tick()
							while true do
								if tick()-eE>=ev or R then break end
								if ay.Enabled then j(2)ay:ToggleShiftLock()j(8)end
								eu=ei.HumanoidRootPart.Position
								if eB then dn(ei)end
								if bJ.FOVMultipliers:FindFirstChild'SpeedStatus'then
									ew=true d6=false cW.AutoBlockSuccess=cW.AutoBlockSuccess+1
									if b5.AutoBlockNotifications.Value then bV.Notify{Title='Auto Block',Content='Successful Block',Duration=7,Image='shield'}end
									break
								end
								X.RenderStepped:Wait()
							end
							if ew and b5.AutoBlockPunch.Value then
								repeat bD()until dk'Punch'
								if b6.AutoPunchMS.Value>0 then bD(b6.AutoPunchMS.Value/1000)end
							else aD:Enable()return true end
							local eF,eG=tick(),ei.HumanoidRootPart
							while tick()-eF<=0.669 do
								if tick()-eg>=1 then bO:FireServerConnection('UseActorAbility','REMOTE_EVENT','Punch')eg=tick()end
								if ay.Enabled then j(2)ay:ToggleShiftLock()j(8)end
								if eC then dn(ei)end
								if b5.AutoParrySprint.Value and(ax.Stamina>0 and ax.CanSprint and ax.BindsEnabled and not ax.IsSprinting)then cY:Sprint(true)end
								local eH=(es.Position-eu).unit
								et:Move(-eH)
								local eI,eJ=(ez.Sounds and ez.Sounds.CriticalPunch)and ez.Sounds.CriticalPunch or ey.Sounds.CriticalPunch,(ez.Sounds and ez.Sounds.Parry)and ez.Sounds.Parry or ey.Sounds.Parry
								if eG:FindFirstChild(eI)or eG:FindFirstChild(eJ)then
									cW.AutoPunchSuccess=cW.AutoPunchSuccess+1
									if b5.AutoBlockNotifications.Value then j(8)bV.Notify{Title='Auto Punch',Content='Successful Punch',Duration=7,Image='flame'}end
									break
								end
								X.RenderStepped:Wait()
							end
						end,function(eE)z('Counter() error:',tostring(eE))aD:Enable()end)
						cY.SpoofedVelocity=nil
						aD:Enable()
						if ex and not ay.Enabled then j(2)ay:ToggleShiftLock()j(8)end
					end
					cY.SpoofedVelocity=nil
					return true
				end
			end,function(en)z('Counter error:',en)return aD:Enable()end)
		end

		-- Animation Trackers for Autoblock (Guest1337, Slasher, JohnDoe, c00lkidd)
		do
			local function el(em,en,eo)return(em and em.Animations and em.Animations[eo])and em.Animations[eo]or en.Animations[eo]end
			local eo=function(eo,ep)
				local er=eo and eo:WaitForChild('HumanoidRootPart',7)
				if(not er)then return end
				local es=er and eo:WaitForChild('Humanoid',7)
				if(not es)then return end
				local et=es:WaitForChild('Animator',5)
				if(not et)then return end
				local eu,ev=eo:GetAttribute'Username'==ai,eo.Parent==bA
				local ew,ex=cY:GetConfig(eo),cY:GetSkinConfig(eo)
				local function ey(ez)
					local eA={}
					for eB,eC in pairs(ez)do
						if eC.SelfOnly and not eu then continue end
						l(function()local eD=el(ex,ew,eB)if eD then eA[eD]=eC end end)
					end
					D(et.AnimationPlayed,function(eB)
						local eC=eA[eB.Animation.AnimationId]
						if eC then if eC.Played then eC.Played(eB)end if eC.Stopped then eB.Stopped:Once(eC.Stopped)eB.Destroying:Once(eC.Stopped)end end
					end)
				end
				local function eA(eB)local eC=eB.Animation local eD=eC.AnimationId local eE=cY.Metas.AttackIdToName[eD]return eC,eD,eE end
				local eB=eo.Name
				if eB=='Guest1337'then
					ey{
						Block={Played=function(eF)eo:SetAttribute('isblocking',true)bD(eF.Length)eo:SetAttribute('isblocking',false)end,Stopped=function()eo:SetAttribute('isblocking',false)end},
						Charge={SelfOnly=true,Played=function()cY.IsCharging=true end,Stopped=function()cY.IsCharging=false end}
					}
				end
				if ep and cY.LocalIsKiller and(bJ.Name=='Slasher'or bJ.Name=='JohnDoe')then
					D(et.AnimationPlayed,function(eC)
						local eD,eE=eA(eC)
						local eG,eH=b5.AutoParryToggle.Value,b5.AutoUse404Error.Value
						if table.find(cY.Metas.AnimationMetas.SentinelAnimations,eE)then
							local eI,eJ=bJ.HumanoidRootPart,eo.HumanoidRootPart
							if b5.QueryAutoblock.Value then eI=bJ.QueryHitbox end
							if(eG or eH)then
								local eK
								if bJ.Name=='Slasher'then if not eG or not dk'RagingPace'then return end eK='RagingPace'
								elseif bJ.Name=='JohnDoe'then if not eH or not dk'404Error'then return end eK='JohnDoe'end
								local eL=cY.AttackHitboxes[eo.Name]
								if eL.fake then return end
								local eM,eN,eO,eP,hcheck=b6[eK..'Range'].Value,b5[eK..'FaceCheck'].Value,bJ.HumanoidRootPart,eo.HumanoidRootPart,b5[eK..'HitboxCheck'].Value
								local eQ,eR=b5.QueryAutoblock.Value and bJ.QueryHitbox or eO,m'Part'
								eR.Parent=d eR.Anchored=true eR.CanCollide=false eR.Transparency=0.5 eR.Color=f(255,0,0)eR.Material=Enum.Material.Air
								b(function()
									while eC.IsPlaying do
										local eS=(eI.Position-eJ.Position).Magnitude
										if(hcheck or eS<=eM)and(not eN or IsFacing2(eI,eJ,0.707,1))and(not hcheck or(function()
											local eT=eP.CFrame
											local eV=eL.size+((eO.Size/2)*(eO.AssemblyLinearVelocity.magnitude/10))
											eR.Size=eV eR.CFrame=eT+(eT.LookVector*(eV.Z/2))
											return bP(eR,eQ)
										end)())then
											if b6.AutoBlockMS.Value>0 then bD(b6.AutoBlockMS.Value/1000)end
											bO:FireServerConnection('UseActorAbility','REMOTE_EVENT',bJ.Name=='JohnDoe'and'404Error'or'RagingPace')
										end
										X.RenderStepped:Wait()
									end
								end,function(eS)z('error in killer auto-block:',eS)end)
								eR:Destroy()
							end
						end
					end)
				end
				if eB=='c00lkidd'then
					D(et.AnimationPlayed,function(eE)
						local eF,eG=eA(eE)
						if table.find(cY.WalkspeedOverrideAnimations,eG)then cY.UsingWalkspeedOverride=true end
						if table.find(cY.WalkspeedOverrideEndedAnims,eG)then cY.UsingWalkspeedOverride=false cY.LungingWalkspeedOverride=false end
						if table.find(cY.WalkspeedOverrideLoopAnims,eG)then
							eE.Destroying:Once(function()cY.UsingWalkspeedOverride=false cY.LungingWalkspeedOverride=false end)
							eE.Stopped:Once(function()cY.UsingWalkspeedOverride=false cY.LungingWalkspeedOverride=false end)
							cY.LungingWalkspeedOverride=true
						end
					end)
				end
				if bJ.Name=='Guest1337'then
					D(et.AnimationPlayed,function(eE)
						local eF,eG=eA(eE)
						if table.find(cY.Metas.AnimationMetas.AutoblockAnimations,eG)then
							local eI=eo
							if(eI)then
								if b5.AutoBlockSounds.Value then
									if eI.Name=='Slasher'then if b5.DetectSlasherSounds.Value then return end
									elseif eI.Name~='Sixer'and eI.Name~='Azure'then return end
								end
								local eJ,eK=eI:FindFirstChild'HumanoidRootPart',bK
								if b5.QueryAutoblock.Value then eK=bJ:FindFirstChild'QueryHitbox'end
								if not eK or not eJ then return end
								local eL,eM=tick(),tick()
								while eE.IsPlaying and tick()-eL<=cY.HitboxesDuration do
									if(dk'Block'and b5.AutoBlockToggle.Value)then if eh(eI,er,eG,tick(),eM)then break end end
									X.RenderStepped:Wait()
								end
							end
						end
					end)
				end
			end
			local function eq(er,es)l(b,eo,function(et)z('CRITICAL error in animation tracker:',et)end,er,es)end
			for es,et in ipairs(cY.Killers)do eq(et)end
			D(C.__KillerCreated.Event,function(es)eq(es)end)
			for es,et in cY.Survivors do eq(et,true)end
			D(C.__SurvivorCreated.Event,function(es)eq(es,true)end)
		end

		-- Utility Tab (ONLY Spectate detector, See ghosts, Auto remove popups, Allow reset character, Better query-hitbox visualizer, Device spoofer + settings)
		ci.PlayerRelatedSettings=cp(cB,{Side='Right',Name='Player related settings'})
		ch.PlayerRelatedSettings=ci.PlayerRelatedSettings:AddTab'Utility'
		ch.PlayerSettings=ci.PlayerRelatedSettings:AddTab'Settings'

		do
			local function el(...)if not b5.SpectateDetectorNotifications.Value then return end return bV.Notify(...)end
			local em=m'ScreenGui'em.Name='SpectatorsGui'em.ResetOnSpawn=false em.IgnoreGuiInset=true em.Parent=gethui()
			local en=m'TextLabel'
			en.BackgroundTransparency=1 en.AnchorPoint=Vector2.new(0.5,1)en.Position=UDim2.new(0.5,0,1,-20)
			en.Size=UDim2.new(0,0,0,20)en.AutomaticSize=Enum.AutomaticSize.X en.Font=Enum.Font.Gotham en.TextSize=14
			en.TextColor3=g(1,1,1)en.TextStrokeColor3=g(0,0,0)en.TextStrokeTransparency=0 en.Visible=false en.Parent=em
			local function eo()local ep=ds()en.Visible=b5.SpectateDetector.Value and ep~=''en.Text='Spectators: '..ep end
			ch.PlayerRelatedSettings:AddToggle('SpectateDetector',bY('SpectateDetector',{Text='Spectate detector',Default=true,[n]=eo}))
			ch.PlayerSettings:AddToggle('SpectateDetectorNotifications',bY('SpectateDetectorNotifications',{Text='Notify spectators',Default=true}))
			local ep={}
			local function eq(er)
				D(er:GetAttributeChangedSignal'SpectateTargetUserId',function()
					eo()
					local es
					if ep[er]then ep[er].Close()end
					if er:GetAttribute'SpectateTargetUserId'==y.UserId then
						es=true
						l(function()
							if not es then return end
							while er:GetAttribute'SpectateTargetUserId'==y.UserId do bD()end
							if not b5.SpectateDetector.Value then return end
							ep[er]=el{Title='Spectate detector',Content=string.format('<font color=%s>%s</font> stopped spectating you','"rgb(0, 255, 0)"',er.Name),Duration=12,Image='triangle-alert',NoQueue=true}
						end)
						if b5.SpectateDetector.Value then
							ep[er]=el{Title='Spectate detector',Content=string.format('<font color=%s>%s</font> is spectating you!','"rgb(255, 0, 0)"',er.Name),Duration=12,Image='triangle-alert',NoQueue=true}
						end
					end
				end)
			end
			D(x.PlayerAdded,eq)
			D(x.PlayerRemoving,function()task.defer(eo)end)
			for er,es in ipairs(x:GetPlayers())do
				eq(es)
				if es:GetAttribute'SpectateTargetUserId'==y.UserId and b5.SpectateDetector.Value then
					el{Title='Spectate detector',Content=string.format('<font color=%s>%s</font> is spectating you!','"rgb(255, 0, 0)"',es.Name),Duration=12,Image='triangle-alert',NoQueue=true}
				end
			end
			eo()
		end

		do
			local el=tick()
			local em,en=filtergc('function',{IgnoreExecutor=true,Name='showGhost'},true),filtergc('function',{IgnoreExecutor=true,Name='hideGhost'},true)
			if em and en then
				A(('ghost modules found in %.2fs'):format(tick()-el))
				ch.PlayerRelatedSettings:AddToggle('SeeGhosts',bY('SeeGhosts',{Text='See ghosts',[n]=function(eo)
					if eo then
						cM.add('GhostVisibility',function()for ep,eq in bB:GetChildren()do if eq:GetAttribute'GhostActor'then em(eq)end end end,0.5)
					else
						cM.disconnect'GhostVisibility'
						if not bJ:FindFirstChild'FOVMultipliers'or not bJ.FOVMultipliers:FindFirstChild'GhostFov'then
							for ep,eq in bB:GetChildren()do if eq:GetAttribute'GhostActor'then en(eq)end end
						end
					end
				end,Tooltip='you could call it schizo mode I guess. Heh'}))
			else A('Didnt find ghost modules.',em,en)end
		end

		ch.PlayerRelatedSettings:AddToggle('AutoClearPopups',bY('AutoClearPopups',{Text='Auto remove popups',[n]=function(el)
			if(el)then for em,en in bu:GetChildren()do if(en.Name=='1x1x1x1Popup')then en:Destroy()end end end
		end}))

		do
			ch.PlayerRelatedSettings:AddToggle('AlwaysShowChat',bY('AlwaysShowChat',{Text='Always show chat',[n]=function(el)
				if el then
					cM.add('AlwaysShowChat',function()ag:FindFirstChildOfClass'ChatWindowConfiguration'.Enabled=true end,0.5)
				else
					cM.disconnect'AlwaysShowChat'
					if cY.GameState==1 then ag:FindFirstChildOfClass'ChatWindowConfiguration'.Enabled=false end
				end
			end}))
		end

		ch.PlayerRelatedSettings:AddToggle('DeviceSpoofer',bY('DeviceSpoofer',{Text='Device spoofer',[n]=function(el)
			l(function()j(2)if el then bO:FireServerConnection('SetDevice','REMOTE_EVENT',b6.ServerDeviceSpooferValue.Value)else bO:FireServerConnection('SetDevice','REMOTE_EVENT',bC)end end)
		end,Tooltip=[[It is normal that your real device will show in the player list, but only to you; to everyone else, it appears as the "Server device", and the game treats you as if you are on "Client device"]]}))

		do
			local el
			el=L(aP.GetPlayerDevice,newcclosure(function(em)
				if b5.ToggleSprintPC.Value then
					local en=debug.traceback()
					if en:find'Sprinting:251'then return ax.IsSprinting and'Mobile'or el(em)end
				end
				if b5.DeviceSpoofer.Value then return b6.ClientDeviceSpooferValue.Value end
				return el(em)
			end))
		end
		ch.PlayerSettings:AddDropdown('ServerDeviceSpooferValue',b_('ServerDeviceSpooferValue',{Text='Server device',Values={'PC','Mobile','Console','Unknown'},Default={bC},Multi=false,[n]=function(el)if b5.DeviceSpoofer.Value then bO:FireServerConnection('SetDevice','REMOTE_EVENT',el[1])end end}))
		ch.PlayerSettings:AddDropdown('ClientDeviceSpooferValue',b_('ClientDeviceSpooferValue',{Text='Client device',Values={'PC','Mobile','Console'},Default={bC},Multi=false}))

		do
			local el=true
			ch.PlayerRelatedSettings:AddToggle('AllowResetting',bY('AllowResetting',{Text='Allow reset character',Tooltip='Reset character in a match',[n]=function(em)
				if em then aR:ToggleResetButton(true)L(aR.ToggleResetButton,function(en,eo)el=eo return end)
				elseif isfunctionhooked(aR.ToggleResetButton)then O(aR.ToggleResetButton)aR:ToggleResetButton(el)end
			end}))
		end

		do
			local ep,eq,es,et,eu,ev,el,em,en,eo,er=false,0,setmetatable({},{__mode='k'}),{},{'QueryHitbox','CollisionHitbox'},{QueryHitbox=true,CollisionHitbox=true}
			local function ew(ex)for ey,ez in ipairs(eu)do local eA=ex:FindFirstChild(ez,true)if eA and eA:IsA'BasePart'then if es[eA]==nil then es[eA]=eA.Transparency end eA.Transparency=1 end end end
			local function ex()for ey,ez in pairs(es)do if ey.Parent then ey.Transparency=ez end end table.clear(es)end
			local function ey()for ez,eA in pairs(et)do eA:Stop(0)eA:Destroy()end table.clear(et)if el then el:Destroy()el=nil end em,en,eo=nil,nil,nil end
			local function ez(eA,eB)
				local eC={}
				for eD,eE in ipairs(eA:GetPlayingAnimationTracks())do
					local eG=eE.Animation
					if eG then
						eC[eE]=true
						local eH=et[eE]
						if not eH then eH=eB:LoadAnimation(eG)eH.Priority=eE.Priority eH.Looped=eE.Looped et[eE]=eH eH:Play(0,eE.WeightCurrent,eE.Speed)
						elseif not eH.IsPlaying then eH:Play(0,eE.WeightCurrent,eE.Speed)end
						eH.TimePosition=eE.TimePosition eH:AdjustSpeed(eE.Speed)eH:AdjustWeight(eE.WeightCurrent,0)
					end
				end
				for eD,eE in pairs(et)do if not eC[eD]then eE:Stop(0)eE:Destroy()et[eD]=nil end end
			end
			local function eA(eB)
				eq+=1
				local eC=eq
				ey()
				if not eB then return end
				local eD,eE=eB:WaitForChild('HumanoidRootPart',5),eB:WaitForChild('QueryHitbox',5)
				if not ep or eC~=eq or not(eD and eE)then return end
				ew(eB)
				local eG=eB.Archivable eB.Archivable=true
				local eH=eB:Clone()
				eB.Archivable=eG
				if not eH then return end
				local eI=eH:FindFirstChildOfClass'Humanoid'
				if not eI then eH:Destroy()return end
				for eJ,eK in ipairs(eH:GetDescendants())do
					if eK:IsA'BaseScript'or eK:IsA'Sound'or eK:IsA'ForceField'then eK:Destroy()
					elseif eK:IsA'Humanoid'then eK.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None eK.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff eK.RequiresNeck=false eK.BreakJointsOnDeath=false
					elseif eK:IsA'BasePart'then
						eK.Anchored=false eK.CanCollide=false eK.CanTouch=false eK.CanQuery=false eK.CastShadow=false
						if ev[eK.Name]then eK.Transparency=1 else eK.Transparency=1-(1-eK.Transparency)/6 end
					end
				end
				en=eH:FindFirstChild'HumanoidRootPart'
				local eJ,eK=eB:FindFirstChildWhichIsA('Animator',true),eI:FindFirstChildOfClass'Animator'
				if not en then eH:Destroy()return end
				if not eK then eK=m'Animator'eK.Parent=eI end
				en.Anchored=true el=eH el.Name='BetterQueryBoxClone'el.Parent=d em=eD
				if eJ then ez(eJ,eK)end
			end
			local function eB(eC)
				local eD=bJ
				local eE=eD and eD:FindFirstChild'QueryHitbox'
				if not eD then return end
				ew(eD)
				if not(el and eE and em and en and em.Parent)then return end
				local eG=CFrame.new(eE.Position)*em.CFrame.Rotation
				if not eo then eo=eG end
				local eH=d:GetAttribute'cl_interp'or 9
				local eI=10^(-eH)
				local eJ,eK,eL=math.clamp(1-eI^eC,0,1),math.clamp(1-(eI/1.5)^eC,0,1),(eG.Position-eo.Position).Magnitude>30 or em.Anchored
				eo=CFrame.new(eo.Position:Lerp(eG.Position,eL and 1 or eJ))*eo.Rotation:Lerp(eG.Rotation,eL and 1 or eK)
				en.CFrame=eo
				local eM,eN=eD:FindFirstChildWhichIsA('Animator',true),el:FindFirstChildOfClass'Humanoid'
				local eO=eN and eN:FindFirstChildOfClass'Animator'
				if eM and eO then ez(eM,eO)end
			end
			ch.PlayerRelatedSettings:AddToggle('BetterQueryBox',bY('BetterQueryBox',{Text='Better Query-Hitbox visualizer',[n]=function(eC)
				if eC then
					ep=true
					if bJ then l(eA,bJ)end
					er=D(bM.Event,function(eD)eA(eD)end)
					X:BindToRenderStep('BetterQueryBox',Enum.RenderPriority.Character.Value+1,eB)
				else
					ep=false eq+=1 X:UnbindFromRenderStep'BetterQueryBox'
					if er then er:Disconnect()er=nil end
					ey()ex()
				end
			end}))
		end

		-- Nosferatu QTE Loop & Azure QTE Hook
		l(function()
			local el
			local function em()local en=bu:FindFirstChild'QTE'return en~=nil and en:FindFirstChild'Zone3'==nil end
			while bD(0.1)do
				if R then return end
				b(function()
					local en,eo=b5.NosferatuMinigame.Value,b5.AutoNosferatuReel.Value
					if en or eo then
						if em()then
							local ep=cY.LocalIsKiller
							if not(ep and eo or en)then return end
							if ep then bO:FireServerConnection(ai..'NosHookQTE','REMOTE_EVENT',true)
							else for eq,er in ipairs(di'Nosferatu')do bO:FireServerConnection(er..'NosHookQTE','REMOTE_EVENT',true)end end
							local eq,er=b6.AutoNosEscapeTimeMin.Value/100,b6.AutoNosEscapeTimeMax.Value/100
							local es=(eq>0 and er>0)and(dG(eq,er)/10)or 0
							if es~=0 then bD(es)else X.RenderStepped:Wait()end
							if not el then
								l(function()
									el=true
									repeat bD()until not em()
									if ep then bV.Notify{Title='Blood Hook',Content='Automatically reeled survivor',Duration=6}
									else bV.Notify{Title='Blood Hook',Content='Successfully escaped',Duration=5}end
									el=false
								end)
							end
						else bD(0.05)end
					end
				end,function(en)z('error in nos auto qte:',en)bD()end)
			end
		end)

		if ba then
			local el
			el=L(ba.new,newcclosure(function(em,en)
				j(2)
				local eo=el(em,en)
				l(function()
					if b5.InfiniteDisarmAttempts.Value then eo.FailedAttempts=-math.huge z'patched FailedAttempts'end
					if b5.AutoDisarmMinigame.Value then
						local ep=dG(b6.AutoDisarmTimeMin.Value*10,b6.AutoDisarmTimeMax.Value*10)/10
						l(function()j(8)bV.Notify{Title='Auto Disarm',Content=string.format('Disarm time: %.2fs',ep),Duration=ep-0.1,Image='loader-circle'}end)
						bD(ep)
						eo.Progress=100
						eo:Destroy()
						l(function()j(8)bV.Notify{Title='Auto Disarm',Content='The disarm minigame was skipped successfully.',Duration=7,Image='check'}end)
					end
				end)
				return eo
			end))
		end

		-- FireServerConnection Hook
		do
			local el
			local ez={
				SetDevice=function(ez,eA,eB)if b5.DeviceSpoofer.Value then eB[3]=b6.ServerDeviceSpooferValue.Value end return eA(ez,unpack(eB))end,
				SetSpectateTarget=function(ez,eA,eB)if b5.AntiDetectSpectate.Value then return end return eA(ez,unpack(eB))end
			}
			el=L(bO.FireServerConnection,newcclosure(function(eA,...)
				j(2)
				if R then return el(eA,...)end
				local eB={...}
				local eC=eB[1]
				if ez[eC]then return ez[eC](eA,el,eB)end
				if tostring(eC):find'NosHookQTE'and not eB[3]and b5.NosferatuPenalty.Value then return z'no penalty lel'end
				return el(eA,unpack(eB))
			end))
		end
		A'[hooks] FireServerConnection hook initialized'

		-- Serialize Hook (for HitboxPush and AntiBait SpoofedVelocity)
		do
			local el
			el=L(az.Serialize,newcclosure(function(...)
				j(2)
				if(cY.GameState~=1)or(tick()-cY.RoundStart<3)then return el(...)end
				local en={...}
				if(e(en[1])~='CFrame')or(e(en[2])~='Vector3')then return el(...)end
				if cY.SpoofedVelocity then en[2]=cY.SpoofedVelocity end
				if cY.AltSpoofedVelocity then en[2]=cY.AltSpoofedVelocity end
				if cY.SpoofedCFrame then en[1]=cY.SpoofedCFrame end
				if b5.HitboxPush.Value and not cY.SpoofedVelocity and not cY.AltSpoofedVelocity and not cY.SpoofedCFrame then
					local eo,ep=...
					local eq,er=bJ
					if eq then er=eq.PrimaryPart else er=eq end
					if eq then eq=eq:FindFirstChildOfClass'Humanoid'end
					if not(er and(eq and(eo.Position-er.Position).Magnitude<15))then return el(eo,ep)end
					local es=eq.MoveDirection
					if es.Magnitude<=0.1 then return el(eo,ep)end
					local et,eu=er.AssemblyLinearVelocity.Magnitude,eq.WalkSpeed
					local ev,ew=math.max(et,eu)*(y:GetNetworkPing()*1000)/b6.PingDivisor.Value,b6.MaxOffset.Value
					local ex,ey=math.min(ev,ew),Vector3.new(es.X,0,es.Z)
					if ey.Magnitude<=0 then return el(eo,ep)end
					eo=eo+ey.Unit*ex
					return el(eo,ep)
				end
				return el(unpack(en))
			end))
		end

		-- Antis Tab (ONLY Anti subspace, Anti blindness, Anti glitched, Anti slow on landing, Anti icy feet + Notify on block)
		ch.AntiAffects=co(cG,{Side='Left',Name='Anti affects'})
		do
			local function ex(ey,ez,eA)
				b(function()j(2)cY.NetworkConnections.StatusRemoved.Callback(eA)j(8)end,function(eB)z('error removing effect',eA,'in HookEffect')end)
				L(ey.Applied,newcclosure(function(...)
					j(2)
					l(function()
						if not b5.Antis_EnableNotifications.Value then return end
						j(8)
						bV.Notify{Title=`Anti {ez}`,Content=`Blocked a {ez} effect from happening`,Duration=3,Image='ban'}
						j(2)
					end)
					j(2)
					coroutine.yield()
				end))
			end
			local function ey(ez,eA)if isfunctionhooked(ez.Applied)then O(ez.Applied)end end
			local function ez(eA,eB,eC)return function(eD)if eD then ex(eA,eB,eC)else ey(eA,eB,eC)end end end

			if bi then ch.AntiAffects:AddToggle('AntiSubspace',bY('AntiSubspace',{Text='Anti subspace',[n]=ez(bi,'subspace','Subspaced')}))end
			if bn then ch.AntiAffects:AddToggle('AntiBlindness',bY('AntiBlindness',{Text='Anti blindness',[n]=ez(bn,'blindness','Blindness')}))end
			if bj then ch.AntiAffects:AddToggle('AntiGlitched',bY('AntiGlitched',{Text='Anti glitched',[n]=ez(bj,'glitched','Glitched')}))end

			ch.AntisMisc=co(cG,{Side='Right',Name='Antis misc'})
			ch.AntisMisc:AddToggle('AntiSlowOnLanding',bY('AntiSlowOnLanding',{Text='Anti slow on landing',[n]=function(eA)if bJ then bJ:SetAttribute('NoFallSlow',eA)end end,Tooltip='Makes you not slow when you fall from any height'}))
			if bl then ch.AntisMisc:AddToggle('AntiIcyFeet',bY('AntiIcyFeet',{Text='Anti icy feet',[n]=ez(bl,'icy feet','IcyFeet')}))end

			ch.AntisSettings=co(cG,{Side='Left',Name='Antis settings'})
			ch.AntisSettings:AddToggle('Antis_EnableNotifications',bY('Antis_EnableNotifications',{Text='Notify on block',Default=true}))
		end

		local function eB()for eC in pairs(b8)do a(bV.Call,eC,'Destroy')end b8={}b7={}end
		da(eB,eB)

		-- Miscallenous Tab (ALL: Ragdolls, Round Timer, Miscallenous, Visual display, Streamer mode)
		ch.FakeDie=co(cH,{Side='Right',Name='Ragdolls'})
		do
			local eK=false
			local function eL()
				eK=true
				local eM=bL
				if(not eM)then return end
				b(aT.EnableRagdoll,function(eN)if eN:find'network ownership on client'then return end z('ragdoll enabling error:',eN)end,bJ)
				eM.PlatformStand=true
			end
			local function eM()
				eK=false
				local eN=bL
				if(not eN)then return end
				b(aT.DisableRagdoll,function(eO)if eO:find'network ownership on client'then return end z('ragdoll disabling error:',eO)end,bJ)
				eN.PlatformStand=false
			end
			local function eN()if(not eK)then j(2)eL()j(8)else j(2)eM()j(8)end end
			ch.FakeDie:AddButton{Text='Ragdoll (not FE)',[n]=eN}:AddKeyPicker('RagdollKeybind',b0('RagdollKeybind',{Mode='Press',Text='Ragdoll',Default='Z'}))
		end

		ch.RoundTimer=co(cH,{Side='Right',Name='Round Timer'})
		ch.RoundTimer:AddSlider('RoundTimerX',bZ('RoundTimerX',{Text='Round timer X',Min=-100,Max=200,Rounding=b3(1),Suffix='%',Default=50,[n]=function(eK)bI.Position=UDim2.new(eK/100,bI.Position.X.Offset,bI.Position.Y.Scale,bI.Position.Y.Offset)end}))
		ch.RoundTimer:AddSlider('RoundTimerY',bZ('RoundTimerY',{Text='Round timer Y',Min=-100,Max=200,Rounding=b3(1),Suffix='%',Default=0,[n]=function(eK)bI.Position=UDim2.new(bI.Position.X.Scale,bI.Position.X.Offset,(eK/100)-0.018,bI.Position.Y.Offset)end}))
		ch.RoundTimer:AddToggle('RoundTimerHideBG',bY('RoundTimerHideBG',{Text='Only show time',[n]=function(eK)bI.ImageTransparency=eK and 1 or 0 bI.Title.TextTransparency=(eK and b5.RoundTimerHideTitle.Value)and 1 or 0 end}))
		ch.RoundTimer:AddToggle('RoundTimerHideTitle',bY('RoundTimerHideTitle',{Text='\u{2514}\u{2500}\u{2500} Hide status',[n]=function(eK)if b5.RoundTimerHideBG.Value then bI.Title.TextTransparency=eK and 1 or 0 end end}))

		ch.Miscallenous=co(cH,{Side='Left',Name='Miscallenous'})
		if MainGame then
			local eK,eL=q.CATSAKEN_SBS,q.CATSAKEN_SBS_DATA
			ch.Miscallenous:AddToggle('OldForsakenMenu',bY('OldForsakenMenu',{Text='Old forsaken menu',Default=isfile'BOOL_OldForsakenMenu'~=false,[n]=function(eM,eN)
				if R then return end
				if eM and q.OFM_IsDisabled then return bV.Call(bU.Toggles.OldForsakenMenu,'SetValue',false)end
				if not eM and q.OFM_IsEnabled and not q.OFM_IsDisabled then return bV.Call(bU.Toggles.OldForsakenMenu,'SetValue',true)end
				if eM and not q.OFM_IsEnabled and not q.OFM_IsDisabled then
					writefile('BOOL_OldForsakenMenu','')
					j(8)
					q.OFM_IsEnabled=true
					if not eN then bV.Notify{Title='Catsaken',Content=[[Loading old forsaken menu.. Do not disable the toggle until loaded]]}end
					eL=eL or tostring(({a(function()return http.request{Url=[[https://raw.githubusercontent.com/aibabylaugh/catsaken/refs/heads/main/sidebarscript.lua]],Method='GET',Headers={['content-type']='application/json'}}.Body end)})[2])
					if not eL:find[[--this watermark is used to confirm that the script by catsaken has been retrieved without failure]]then
						q.OFM_IsEnabled=false
						return bV.Notify{Title='old forsaken menu',Content='error while loading'},A('load err on sidebar:',eL)
					end
					q.CATSAKEN_SBS_DATA=eL
					if not eK then eK=loadstring(eL)()aB=eK q.CATSAKEN_SBS=eK eK:Run()end
				end
			end}))
			ch.Miscallenous:AddButton{Text='Disable old forsaken (One-Time press)',Tooltip=[[Old menu cannot be re-enabled without rejoining after being disabled]],Func=function()
				if q.OFM_IsDisabled or not eK then return end
				a(delfile,'BOOL_OldForsakenMenu')
				q.OFM_IsDisabled=true
				bV.Call(bU.Toggles.OldForsakenMenu,'SetValue',false)
				eK:Stop()
			end}
			ch.Miscallenous:AddToggle('AntiDetectSpectate',bY('AntiDetectSpectate',{Text='Anti detect spectate',[n]=function(eM)if eM then l(function()bO:FireServerConnection('SetSpectateTarget','REMOTE_EVENT')end)end end,Tooltip=[[Prevent hackers with a spectate detector (like catsaken) from seeing you are spectating them]]}))
			ch.Miscallenous:AddButton{Text=utf8.char(0x26a0)..' PANIC '..utf8.char(0x26a0),Tooltip=[[Will disable ALL your features immediately after pressing INCLUDING settings like your autoblock, auto m1, stamina, etc!]],Func=function()b(cr,function(eM)z('error in PANIC:',eM)end)end}
		end

		do
			ch.VisualDisplay=co(cH,{Side='Left',Name='Visual display'})
			local eL,eM,eN,eO,eP,eQ,eR,eK=true,true,true,true,true,' | ',16
			ch.VisualDisplay:AddToggle('FpsPingVisual',bY('FpsPingVisual',{Text='Visuals',[n]=function(eS)
				if eS then
					local eT,eU,eV=a(function()local eT=readfile'NewCatsaken/VisualsSavedPosition.txt':split'/'return tonumber(eT[1]),tonumber(eT[2])end)
					if not eT then eU,eV=-12,12 end
					eK=m'ScreenGui'eK.Parent=gethui()eK.ResetOnSpawn=false eK.IgnoreGuiInset=true eK.Name='CatsakenVisuals'
					local eW=m'TextLabel'
					eW.AnchorPoint=Vector2.new(1,0)eW.TextXAlignment=Enum.TextXAlignment.Right eW.Position=UDim2.new(1,eU,0,eV)
					eW.AutomaticSize=Enum.AutomaticSize.XY eW.TextColor3=f(255,255,255)eW.TextStrokeTransparency=0
					eW.Parent=eK eW.Font=Enum.Font.RobotoMono eW.TextSize=eR eW.BackgroundTransparency=1 eW.Text='Rendering ..'
					local eX,eY=_.PerformanceStats.Ping,m'UIDragDetector'
					eY.Parent=eW eY.ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset
					local eZ=12
					local function e_(e0)
						local e1=m'Frame'
						e1.BackgroundColor3=f(200,200,200)e1.BorderSizePixel=0 e1.AnchorPoint=Vector2.new(0.5,0.5)e1.Position=UDim2.fromScale(0.5,0.5)
						e1.Size=e0 and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0)e1.Parent=eK e1.Visible=false
						local e2=m'UIStroke'e2.Parent=e1 e2.Color=f(0,0,0)e2.Thickness=1
						return e1
					end
					local e0,e1,e2,e3=e_(false),(e_(true))
					D(eY.DragContinue,function(e4)
						if not e2 then e2,e3=e4,eW.Position return end
						local e5=e4-e2
						local e6,e7,e8,e9,fa,fb=e3.X.Offset+e5.X,e3.Y.Offset+e5.Y,eK.AbsoluteSize.X,eK.AbsoluteSize.Y,eW.AbsoluteSize.X,eW.AbsoluteSize.Y
						local fc,fd=math.abs(e8+e6-fa/2-e8/2)<eZ,math.abs(e7+fb/2-e9/2)<eZ
						if fc then e6=fa/2-e8/2 end
						if fd then e7=e9/2-fb/2 end
						e0.Visible,e1.Visible=true,true
						eW.Position=UDim2.new(e3.X.Scale,e6,e3.Y.Scale,e7)
					end)
					D(eY.DragEnd,function()
						e2=nil e0.Visible,e1.Visible=false,false
						writefile('NewCatsaken/VisualsSavedPosition.txt',eW.Position.X.Offset..'/'..eW.Position.Y.Offset)
					end)
					local e4=144
					local e5,e6,e7,e8=table.create(e4,0),0,0,0
					X:BindToRenderStep('FpsVisual',Enum.RenderPriority.Camera.Value,function(e9)
						if e9>0 then local fa=math.min(1/e9,1000)e6=e6%e4+1 if e8<e4 then e8+=1 end e7=e7-e5[e6]+fa e5[e6]=fa end
						local fa={}
						if eL then local fb=e8>0 and e7/e8 or 0 fa[#fa+1]=('%.0f fps'):format(fb)end
						if eM then fa[#fa+1]=('%.0fms'):format(eX:GetValue())end
						if eN then fa[#fa+1]=cW.AutoBlockSuccess..' blocks'end
						if eO then fa[#fa+1]=cW.AutoPunchSuccess..' punches'end
						if eP then fa[#fa+1]=cW.RoundsPlayed..' rounds'end
						eW.Text=table.concat(fa,eQ)
					end)
				elseif eK then eK=eK:Destroy()X:UnbindFromRenderStep'FpsVisual'end
			end}))
			ch.VisualDisplay:AddToggle('PingDisplay',bY('PingDisplay',{Text='Display ping',Default=true,[n]=function(eS)eM=eS end}))
			ch.VisualDisplay:AddToggle('FpsDisplay',bY('FpsDisplay',{Text='Display FPS',Default=true,[n]=function(eS)eL=eS end}))
			ch.VisualDisplay:AddToggle('BlockDisplay',bY('BlockDisplay',{Text='Display Auto-Block blocks',Default=true,[n]=function(eS)eN=eS end}))
			ch.VisualDisplay:AddToggle('PunchDisplay',bY('PunchDisplay',{Text='Display Auto-Block punches',Default=true,[n]=function(eS)eO=eS end}))
			ch.VisualDisplay:AddToggle('RoundsDisplay',bY('RoundsDisplay',{Text='Display rounds played',Default=true,[n]=function(eS)eP=eS end}))
			ch.VisualDisplay:AddInput('DisplaySeperator',b1('DisplaySeperator',{ClearTextOnFocus=false,Finished=true,Text='Seperator',Default=' | ',Placeholder='Text',ClearTextOnBlur=false,[n]=function(eS)eQ=eS end}))
			ch.VisualDisplay:AddSlider('DisplayTextSize',bZ('DisplayTextSize',{Text='Text size',Min=4,Max=40,Rounding=b3(1),Default=16,[n]=function(eS)eR=eS if eK then eK.TextLabel.TextSize=eS end end}))
		end

		ch.StreamerMode=co(cH,{Side='Right',Name='Streamer mode'})
		do
			ch.StreamerMode:AddInput('NameHiderIcon',b1('NameHiderIcon',{ClearTextOnFocus=false,Finished=true,Text='Icon (FILE NAME ONLY)',Default='NewCatsaken/catsaken_v5.png',Placeholder='Text',ClearTextOnBlur=false}))
			ch.StreamerMode:AddInput('NameHiderText',b1('NameHiderText',{ClearTextOnFocus=false,Finished=true,Text='Name',Default='Catsaken Protection',Placeholder='Text',ClearTextOnBlur=false}))
			local eK=b6.NameHiderText.Value or'Catsaken Protection'
			ch.StreamerMode:AddToggle('NameHider',bY('NameHider',{Text='Name hider (client)',[n]=function(eL)
				if eL then aj='[Redacted]'eK=b6.NameHiderText.Value else aj=ai end
				local eM=getcustomasset(b6.NameHiderIcon.Value)
				q.WelcomeLabel:SetText(q.WelcomeText:gsub('NAME',aj))
				local function eN(eO)
					if eO:IsA'TextLabel'or eO:IsA'TextButton'or eO:IsA'TextBox'then
						if eL then eO.Text=eO.Text:gsub(ai,eK)else eO.Text=eO.Text:gsub(eK,ai)end
					elseif eO.Name=='PlayerIcon'then
						if eL then eO.Image=eM else eO.Image='rbxthumb://type=AvatarHeadShot&id='..y.UserId..'&w=420&h=420'end
					elseif eO.Name=='AvatarImage'and eO:IsA'ImageLabel'then
						if eL then eO.Image=eM else eO.Image='rbxthumb://type=AvatarHeadShot&id='..y.UserId..'&w=150&h=150'end
					end
				end
				if bv then for eO,eP in pairs(bv:GetDescendants())do eN(eP)end end
				if bw:FindFirstChild'PlayerListFrame'then
					for eO,eP in pairs(bw.PlayerListFrame:GetDescendants())do if eP:IsDescendantOf(bw.PlayerListFrame.LocalPlayerButton)then eN(eP)end end
				end
				for eO,eP in bw:GetChildren()do
					if eP.Name==ai and eP:FindFirstChild('ProfileFrame',true)then for eQ,eR in pairs(eP:GetDescendants())do eN(eR)end end
				end
			end,Tooltip=[[If you are recording a video/clip, enable this so people do not see your name]]}))
			ch.StreamerMode:AddLabel{Text='Re-Enable after changing setting',DoesWrap=true}
		end

		-- Namecall Hook (DeviceSpoofer)
		do
			local eL=getrawmetatable(c)
			setreadonly(eL,false)
			q.GAME_MT=eL
			local eM=q.OLD_GAMENC or eL.__namecall
			q.OLD_GAMENC=eM
			eL.__namecall=newcclosure(function(eN,...)
				if R then return eM(eN,...)end
				local eO={...}
				if(e(eN)=='Instance')then
					if(eN==y and getnamecallmethod()=='GetAttribute'and eO[1]=='Device'and b5.DeviceSpoofer.Value)then
						return b6.ClientDeviceSpooferValue.Value
					end
				end
				return eM(eN,unpack(eO))
			end)
			A'[metahooks] __namecall hook initialized'
		end

		cc=true

		function Unload()
			if R then return end
			a(ClearConsole)
			R=true
			z'Destroying ..!'
			q.CATSAKEN_UNLOAD=nil
			Unload=nil
			a(function()q.__VpChar:Destroy()end)
			b(function()q.GAME_MT.__namecall=q.OLD_GAMENC end,function(eQ)z('failed to restore namecall:',eQ)end)
			b(function()G:Destroy()H:Destroy()end,function(eQ)z('failed to destroy esp gui:',eQ)end)
			a(function()gethui().CatsakenVisuals:Destroy()X:UnbindFromRenderStep'FpsVisual'end)
			b(function()
				for eQ,eR in pairs(cZ)do eR.Frame:Destroy()eR.HealthBar:Destroy()end
				for eQ,eR in pairs(c_)do eR.Highlight:Destroy()end
				for eQ,eR in pairs(c0)do eR.Circle:Destroy()end
				STLE()
				a(function()gethui().LabelEspBB:Destroy()end)
				table.clear(cZ)table.clear(c_)table.clear(c0)table.clear(c1)
			end,function(eQ)z('failed to destroy esps:',eQ)end)
			if aV and aW and cY.NetworkConnections and cY.NetworkConnections.CreateProjectile then cY.NetworkConnections.CreateProjectile.Callback=cY.OldProjectileCreate end
			bI.Position=UDim2.new(0.5,0,-1.7999999999999998E-2,0)
			bI.ImageTransparency=0
			bI.Title.TextTransparency=0
			dV:Disconnect()
			local eQ=#C
			A('Disconnecting',eQ,'connections from the script')
			for eR=1,eQ do a(function()local eS=C[eR]if e(eS)=='Instance'then eS:Destroy()else eS:Disconnect()end end)end
			for eR=1,#cY.AzureDebris do a(function()cY.AzureDebris[eR].RootPart.RANGEVIS:Destroy()end)end
			for eR=1,#cY.TaphDebris do a(function()cY.TaphDebris[eR].SubspaceBox.RANGEVIS:Destroy()end)end
			dP:Destroy()
			cr(true)
			bV.Call(bU,'Unload')
			_G.globaluilibrary=nil
			q.catsakenexecuted=false
			for eR,eS in pairs(I)do a(O,eR)end
		end
		q.CATSAKEN_UNLOAD=Unload

		-- Sound Tracker (Autoblock Sounds & AutoClone Sounds)
		D(by.DescendantAdded,function(eR)
			if R then return end
			if eR:IsA'Sound'then
				b(function()
					if not eR.Parent then return end
					local eS=eR.Parent.Parent
					if not eS or not eS:FindFirstChild'HumanoidRootPart'then return end
					local eX=(not cY.LocalIsKiller and eS.Parent==bA)and eS or nil
					if eX then
						if bJ.Name=='007n7'and b5.AutoCloneToggle.Value and table.find(cY.Metas.SoundMetas.AutoCloneSounds,eR.SoundId)then
							local eY=cY.Metas.AttackIdToName[eR.SoundId]
							if not eY then return z'[auto clone] attack name nil'end
							local eZ=m'Part'
							eZ.Parent=d eZ.Anchored=true eZ.CanCollide=false eZ.Transparency=0.5 eZ.Color=f(255,0,0)eZ.Material=Enum.Material.Air
							local e_=tick()
							while eR.IsPlaying and tick()-e_<=cY.HitboxesDuration do
								if dk'Clone'then
									local e0,e1=eX.HumanoidRootPart,bJ.HumanoidRootPart
									local e2,e3=(e1.Position-e0.Position).Magnitude,b5.N7HitboxCheck.Value
									if(e3 or e2<=b6.N7Range.Value)and(e2<=5 or not b5.N7FaceCheck.Value or IsFacing2(e1,e0,0.707,1))and(not e3 or(function()
										local e4=cY.Metas.HitboxSizesMeta[eX.Name..eY]or cY.AttackHitboxes[eX.Name]
										if not e4.fake then
											local e5=eX.HumanoidRootPart.CFrame
											local e7=bJ.HumanoidRootPart
											local e8,e9=b5.QueryAutoblock.Value and bJ.QueryHitbox or e7,e4.size+((e7.Size/2)*(e7.AssemblyLinearVelocity.magnitude/10))
											eZ.Size=e9 eZ.CFrame=e5+(e5.LookVector*(e9.Z/2))
											return bP(eZ,e8)
										end
									end)())then
										if b6.AutoBlockMS.Value>0 then bD(b6.AutoBlockMS.Value/1000)end
										bO:FireServerConnection('UseActorAbility','REMOTE_EVENT','Clone')
									end
								end
								X.RenderStepped:Wait()
							end
							eZ:Destroy()
						elseif table.find(cY.Metas.SoundMetas.AutoblockSounds,eR.SoundId)and b5.AutoBlockToggle.Value and b5.AutoBlockSounds.Value and bJ.Name=='Guest1337'and(eX.Name~='Slasher'or b5.DetectSlasherSounds.Value)and eX.Name~='Sixer'and eX.Name~='Azure'then
							local eY,eZ,e_=bJ.HumanoidRootPart,tick(),tick()
							while eR.IsPlaying and tick()-eZ<=cY.HitboxesDuration do
								if(dk'Block')then if eh(eX,eY,eR.SoundId,tick(),e_)then break end end
								X.RenderStepped:Wait()
							end
						end
					end
				end,function(eS)z('error in sound tracker:',eS)end)
			end
		end)

		q.ErrLogConnection:Disconnect()
		do
			local eR=string.format('%.1fs',tick()-E)
			bV.Notify{Title='Init',Content='Initialized in '..eR,Duration=5,Image='loader-circle'}
			cg:SetFooter(`[{_G.CATVERSION} - Custom v1.1] : {p and'made by mursufan | happy xmas!'or'Dev'}`)
		end

		-- Migrate & Clean old "mehub" config from CatsakenRemastered_NG to CatsakenCustom_NG
		local function MigrateMehubConfig()
			local oldPath='CatsakenRemastered_NG/settings/mehub.json'
			local newFolder=CUSTOM_CONFIG_FOLDER..'/settings'
			local newPath=newFolder..'/mehub.json'
			if isfile(oldPath)and not isfile(newPath)then
				if not isfolder(CUSTOM_CONFIG_FOLDER)then makefolder(CUSTOM_CONFIG_FOLDER)end
				if not isfolder(newFolder)then makefolder(newFolder)end
				local ok,err=a(function()
					local raw=readfile(oldPath)
					local decoded=Y:JSONDecode(raw)
					if type(decoded)=='table'and type(decoded.objects)=='table'then
						local cleaned={}
						for _,obj in ipairs(decoded.objects)do
							local idx=obj.idx
							if idx and(bU.Toggles[idx]~=nil or bU.Options[idx]~=nil)then
								cleaned[#cleaned+1]=obj
							end
						end
						decoded.objects=cleaned
						writefile(newPath,Y:JSONEncode(decoded))
						A('[Config] Migrated and cleaned mehub.json to '..newPath..' ('..#cleaned..' items kept)')
					end
				end)
				if not ok then z('[Config] Failed to migrate mehub.json:',err)end
			end
		end

		-- Ensure Default config exists as an all-OFF reset config
		local function EnsureDefaultResetConfig()
			local defaultFolder=CUSTOM_CONFIG_FOLDER..'/settings'
			local defaultPath=defaultFolder..'/Default.json'
			local versionMarker=defaultFolder..'/.v1_1'
			if not isfile(defaultPath)or not isfile(versionMarker)then
				if not isfolder(CUSTOM_CONFIG_FOLDER)then makefolder(CUSTOM_CONFIG_FOLDER)end
				if not isfolder(defaultFolder)then makefolder(defaultFolder)end
				local prevActive=bV.ActiveConfig
				bV.AutosavePaused=true
				a(function()bV.Elevate(function()ca:Save('Default')end)end)
				bV.ActiveConfig=prevActive
				bV.AutosavePaused=false
				if isfile(defaultPath)then
					a(function()
						local decoded=Y:JSONDecode(readfile(defaultPath))
						if type(decoded)=='table'and type(decoded.objects)=='table'then
							for _,obj in ipairs(decoded.objects)do
								if obj.type=='Toggle'then obj.value=false end
							end
							writefile(defaultPath,Y:JSONEncode(decoded))
							writefile(versionMarker,'1.1')
						end
					end)
				end
			end
		end

		do
			ce=true
			j(8)
			ca:SetLibrary(bU)
			ca:SetFolder(CUSTOM_CONFIG_FOLDER)
			ca:IgnoreThemeSettings()
			ca:SetIgnoreIndexes{'OldForsakenMenu','AutoSaveConfig'}
			local eS,eV,eW=ca.Load,ca.Save,ca.Delete
			function ca.Load(self,eX,...)local eY,eZ=eS(self,eX,...)if eY then bV.ActiveConfig=eX end return eY,eZ end
			function ca.Save(self,eX,...)local eY,eZ=eV(self,eX,...)if eY then bV.ActiveConfig=eX end return eY,eZ end
			if eW then function ca.Delete(self,eX,...)if bV.ActiveConfig==eX then bV.ActiveConfig=nil end return eW(self,eX,...)end end
			MigrateMehubConfig()
			EnsureDefaultResetConfig()
			ca:BuildConfigSection(cJ)
			ch.ConfigOptions=co(cJ,{Side='Right',Name='Config Options'})
			ch.ConfigOptions:AddToggle('AutoSaveConfig',bY('AutoSaveConfig',{Text='Auto save config',Default=false,Tooltip='Automatically save changes to the active config (OFF by default so PANIC does not overwrite your config)'}))
			ca:LoadAutoloadConfig()
			if not bV.ActiveConfig and isfile(CUSTOM_CONFIG_FOLDER..'/settings/mehub.json')then
				a(function()bV.Elevate(function()ca:Load('mehub')end)end)
				bV.ActiveConfig='mehub'
				a(function()ca:SetAutoloadConfig('mehub')end)
				bV.Notify{Title='Catsaken',Content='Migrated & loaded mehub config (cleaned)',Duration=5,Image='check'}
			elseif not bV.ActiveConfig then
				local eX='Default'
				a(function()bV.Elevate(function()ca:Load(eX)end)end)
				bV.ActiveConfig=eX
				a(function()ca:SetAutoloadConfig(eX)end)
				bV.Notify{Title='Catsaken',Content='Created and loaded Default config (All OFF)',Duration=4,Image='check'}
			end
			if not b5.NameHider.Value then q.WelcomeLabel:SetText(q.WelcomeText:gsub('NAME',ai))end
			local eX=false
			function bV.TriggerSave()
				if eX or not cc or bV.AutosavePaused or not b5.AutoSaveConfig.Value then return end
				local eY=bV.ActiveConfig
				if not eY or eY=='Default'then return end
				eX=true
				task.defer(function()eX=false if R then return end a(function()bV.Elevate(function()return ca:Save(eY)end)end)end)
			end
		end
	end,function(cg)
		z('Screnshot this whole yellow text:\n'..debug.traceback()..'The error:\n'..cg)
		if CHANGELOADSTATE then
			q.LOADING_ERROR=true
			CHANGELOADSTATE(q.ScaryErrorText or[[Error occured! Please report on github.
(say /console or press F9)]])
			CHANGELOADSTATE=r
		end
	end)
end

local aa=q.ErrLogConnection
if aa then aa:Disconnect()q.ErrLogConnection=nil end
q.ErrLogConnection=GetService'LogService'.MessageOut:Connect(function(ab,ac)
	if ac==Enum.MessageType.MessageError and ab:find'__SCRIPT'then
		z('Screnshot this whole yellow text:\n'..tostring(ab))
		if CHANGELOADSTATE then
			q.LOADING_ERROR=true
			CHANGELOADSTATE(q.ScaryErrorText or[[Error occured! Please report on github.
(say /console or press F9)]])
			CHANGELOADSTATE=r
		end
	end
end)
q.__SCRIPT()
