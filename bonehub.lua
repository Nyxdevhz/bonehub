do
    local env = type(getgenv) == "function" and getgenv() or _G
    if env.BoneHubLoading or env.BoneHubRunning then return end
    env.BoneHubLoading = true
    if not game:IsLoaded() then game.Loaded:Wait() end
    local players = game:GetService("Players")
    while not players.LocalPlayer do task.wait(0.2) end
    local player = players.LocalPlayer
    player:WaitForChild("PlayerGui")
    local storage = game:GetService("ReplicatedStorage")
    storage:WaitForChild("Shared")
    storage:WaitForChild("Packages")
    local character = player.Character or player.CharacterAdded:Wait()
    character:WaitForChild("HumanoidRootPart")
    task.wait(5)
    env.BoneHubLoading = nil
end
local a=game:GetService("Players")local b=game:GetService("ReplicatedStorage")local c=game:GetService("CollectionService")local d=game:GetService("PathfindingService")local e=a.LocalPlayer;local f=game:GetService("HttpService")local g=game:GetService("MarketplaceService")local h=game.Name;pcall(function()local i=g:GetProductInfo(game.PlaceId)if i and type(i.Name)=="string"and i.Name~=""then h=i.Name end end)local j=(function()
 local UIS=game:GetService("UserInputService")
 local ui={Unloaded=false,Options={}}
 local rgb=Color3.fromRGB
 local function P(...)local t={}for i,v in ipairs({...})do t[i]=rgb(v[1],v[2],v[3])end;return t end
 local themes={
  Laranja=P({16,17,19},{10,11,13},{46,47,52},{70,72,78},{62,64,70},{236,236,238},{196,198,204},{255,140,26}),
  Roxo=P({38,20,72},{22,10,48},{70,48,112},{100,76,148},{86,62,132},{242,238,255},{208,196,236},{168,120,255}),
  Branco=P({255,255,255},{238,240,244},{250,251,253},{185,192,204},{214,219,228},{20,24,31},{70,78,90},{15,91,196}),
  Sakura=P({92,34,60},{70,22,44},{136,62,94},{178,100,136},{158,80,115},{255,240,246},{242,200,218},{255,128,180}),
  Vermelho=P({52,8,12},{34,4,7},{96,22,28},{134,42,50},{116,32,39},{255,238,238},{232,190,192},{235,50,60}),
  Preto=P({0,0,0},{4,4,4},{26,26,26},{58,58,58},{42,42,42},{232,232,232},{160,160,160},{120,122,130})}
 local BG,SIDE,CARD,LINE,HOVER,TXT,SUB,ACC=table.unpack(themes.Laranja)
 local KNOB=rgb(254,254,253)
 local conns={}
 local function on(sig,fn)local c=sig:Connect(fn)table.insert(conns,c)return c end
 local function new(class,props,parent)local o=Instance.new(class)for k,v in pairs(props)do o[k]=v end;o.Parent=parent;return o end
 local function round(o,r)new("UICorner",{CornerRadius=UDim.new(0,r or 8)},o)return o end
 local function frame(parent,size,color,props)local p={Size=size,BackgroundColor3=color or BG,BackgroundTransparency=color and 0 or 1,BorderSizePixel=0}for k,v in pairs(props or{})do p[k]=v end;return new("Frame",p,parent)end
 local function text(class,parent,str,size,props)local p={Text=str,Size=size,BackgroundTransparency=1,BorderSizePixel=0,TextColor3=TXT,TextSize=13,Font=Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd}for k,v in pairs(props or{})do p[k]=v end;if class=="TextButton"then p.AutoButtonColor=false end;return new(class,p,parent)end
 local function list(o,pad)return new("UIListLayout",{Padding=UDim.new(0,pad or 0),SortOrder=Enum.SortOrder.LayoutOrder},o)end
 local function padding(o,x,y)new("UIPadding",{PaddingLeft=UDim.new(0,x),PaddingRight=UDim.new(0,x),PaddingTop=UDim.new(0,y),PaddingBottom=UDim.new(0,y)},o)end
 local gui=new("ScreenGui",{Name="BoneHubUI",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=50},nil)
 if not pcall(function()gui.Parent=gethui and gethui()or game:GetService("CoreGui")end)then gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")end
 local function press(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
 local function moved(i)return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
 local function drag(handle,fn)local active,start=false,nil
  on(handle.InputBegan,function(i)if press(i)then active=true;start=i.Position;fn(i.Position,nil)end end)
  on(UIS.InputChanged,function(i)if active and moved(i)then fn(i.Position,i.Position-start)end end)
  on(UIS.InputEnded,function(i)if press(i)then active=false end end)
 end
 function ui:Notify(o)
  local n=round(frame(gui,UDim2.fromOffset(280,56),CARD,{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-16,1,-16)}))
  padding(n,12,8)
  text("TextLabel",n,o.Title,UDim2.new(1,0,0,18),{TextColor3=ACC})
  text("TextLabel",n,o.Content,UDim2.new(1,0,0,18),{Position=UDim2.fromOffset(0,20),TextSize=12})
  task.delay(o.Duration or 4,function()n:Destroy()end)
 end
 function ui:SetTheme(name)
  local new=themes[name]if not new then return end
  local old={BG,SIDE,CARD,LINE,HOVER,TXT,SUB,ACC}
  local all=gui:GetDescendants()
  for _,o in ipairs(all)do
   for _,prop in ipairs({"BackgroundColor3","TextColor3","PlaceholderColor3","Color","ScrollBarImageColor3"})do
    local ok,cur=pcall(function()return o[prop]end)
    if ok then for i=1,8 do if cur==old[i]then o[prop]=new[i]break end end end
   end
  end
  BG,SIDE,CARD,LINE,HOVER,TXT,SUB,ACC=table.unpack(new)
 end
 function ui:Unload()for _,c in ipairs(conns)do c:Disconnect()end;gui:Destroy()end
 function ui:CreateWindow(o)
  local main=round(frame(gui,UDim2.fromOffset(780,480),BG,{BackgroundTransparency=0.32,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ClipsDescendants=true}),12)
  new("UIStroke",{Color=LINE},main)
  local view=workspace.CurrentCamera.ViewportSize
  new("UIScale",{Scale=math.min(1,view.X/820,view.Y/520)},main)
  local side=frame(main,UDim2.new(0,180,1,0),SIDE,{BackgroundTransparency=0.55})round(side,12)
  local logo=round(text("TextLabel",side,"N",UDim2.fromOffset(34,34),{Position=UDim2.fromOffset(12,12),BackgroundTransparency=0,BackgroundColor3=ACC,TextSize=18,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center}),17)
  text("TextLabel",side,"Nyxdevhz",UDim2.new(1,-60,0,18),{Position=UDim2.fromOffset(54,12),Font=Enum.Font.GothamBold,TextSize=15})
  text("TextLabel",side,(o.Title:gsub("^Nyxdevhz %- ","")),UDim2.new(1,-60,0,14),{Position=UDim2.fromOffset(54,31),TextColor3=SUB,TextSize=11})
  local search=round(text("TextBox",side,"",UDim2.new(1,-20,0,30),{Position=UDim2.fromOffset(10,58),BackgroundTransparency=0,BackgroundColor3=CARD,PlaceholderText="Search",PlaceholderColor3=SUB,ClearTextOnFocus=false}))
  padding(search,10,0)
  local nav=frame(side,UDim2.new(1,-20,1,-108),nil,{Position=UDim2.fromOffset(10,98)})list(nav,4)
  local head=frame(main,UDim2.new(1,-180,0,48),nil,{Position=UDim2.fromOffset(180,0),Active=true})
  local title=text("TextLabel",head,"",UDim2.new(1,-60,1,0),{Position=UDim2.fromOffset(16,0),Font=Enum.Font.GothamBold,TextSize=17})
  local mini=text("TextButton",head,"-",UDim2.fromOffset(30,30),{Position=UDim2.new(1,-40,0,9),TextSize=22,TextXAlignment=Enum.TextXAlignment.Center})
  local body=frame(main,UDim2.new(1,-180,1,-48),nil,{Position=UDim2.fromOffset(180,48)})
  local open=round(text("TextButton",gui,"N",UDim2.fromOffset(44,44),{Position=UDim2.new(0,14,0.5,-22),BackgroundTransparency=0,BackgroundColor3=ACC,TextSize=20,TextXAlignment=Enum.TextXAlignment.Center,Visible=false}),22)
  task.spawn(function()
   local asset=getcustomasset or getsynasset
   if not asset or not writefile then warn("[Nyxdevhz] Executor sem suporte a imagem")return end
   local ok,err=pcall(function()
    local data=game:HttpGet("https://raw.githubusercontent.com/Nyxdevhz/bonehub/main/logo.png")
    assert(data:sub(2,4)=="PNG","logo.png nao encontrado ou nao e PNG")
    writefile("Nyxdevhz_logo.png",data)
    local id=asset("Nyxdevhz_logo.png")
    for _,holder in ipairs({logo,open})do
     round(new("ImageLabel",{Image=id,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop},holder),22)
     holder.TextTransparency=1
    end
   end)
   if not ok then warn("[Nyxdevhz] Logo:",err)end
  end)
  local function show(v)main.Visible=v;open.Visible=not v end
  on(mini.Activated,function()show(false)end)local from,dragged=nil,false;drag(open,function(_,delta)if not delta then from=open.Position;dragged=false else if delta.Magnitude>6 then dragged=true end;open.Position=UDim2.new(from.X.Scale,from.X.Offset+delta.X,from.Y.Scale,from.Y.Offset+delta.Y)end end)on(open.Activated,function()if not dragged then show(true)end end)
  on(UIS.InputBegan,function(i)if i.KeyCode==o.MinimizeKey or i.KeyCode==Enum.KeyCode.LeftControl or i.KeyCode==Enum.KeyCode.RightControl then show(not main.Visible)end end)
  local origin
  drag(head,function(_,delta)if not delta then origin=main.Position else main.Position=UDim2.new(origin.X.Scale,origin.X.Offset+delta.X,origin.Y.Scale,origin.Y.Offset+delta.Y)end end)
  local rows,pages={},{}
   local function section(column,name,page)
   local box=frame(column,UDim2.new(1,0,0,0),nil,{AutomaticSize=Enum.AutomaticSize.Y})list(box,6)
   text("TextLabel",box,name,UDim2.new(1,0,0,16),{TextColor3=SUB,TextSize=12,LayoutOrder=0})
   local card=round(frame(box,UDim2.new(1,0,0,0),CARD,{BackgroundTransparency=0.35,AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1}),10)list(card)
   local count=0
   local function row(label,height)count=count+1
    local r=frame(card,UDim2.new(1,0,0,height or 38),nil,{LayoutOrder=count})padding(r,12,0)
    if count>1 then frame(r,UDim2.new(1,0,0,1),LINE)end
    table.insert(rows,{frame=r,name=label,box=box,section=name,page=page})return r
   end
   local S={}
   local function control(id,c)ui.Options[id]=c;return c end
   function S:AddToggle(id,cfg)
    local r=row(cfg.Title)
    text("TextLabel",r,cfg.Title,UDim2.new(1,-50,1,0))
    local b=round(text("TextButton",r,"",UDim2.fromOffset(38,20),{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),BackgroundTransparency=0,BackgroundColor3=LINE}),10)
    local knob=round(frame(b,UDim2.fromOffset(14,14),KNOB,{Position=UDim2.fromOffset(3,3)}),7)
    local c={Type="Toggle",Value=false}
    local function paint()b.BackgroundColor3=c.Value and ACC or LINE;knob.Position=UDim2.fromOffset(c.Value and 21 or 3,3)end
    function c:SetValue(v)c.Value=not not v;paint()task.spawn(cfg.Callback,c.Value)end
    on(b.Activated,function()c:SetValue(not c.Value)end)
    if cfg.Default then c:SetValue(true)end
    return control(id,c)
   end
   function S:AddButton(cfg)
    local r=row(cfg.Title)
    text("TextLabel",r,cfg.Title,UDim2.new(1,-90,1,0))
    local b=round(text("TextButton",r,"Run",UDim2.fromOffset(78,26),{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),BackgroundTransparency=0,BackgroundColor3=HOVER,TextXAlignment=Enum.TextXAlignment.Center}))
    on(b.Activated,function()task.spawn(cfg.Callback)end)
   end
   function S:AddParagraph(cfg)
    local r=row(cfg.Title,0)r.AutomaticSize=Enum.AutomaticSize.Y
    local function str(d)return cfg.Title..": "..tostring(d)end
    local l=text("TextLabel",r,str(cfg.Content),UDim2.new(1,0,0,0),{AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextColor3=SUB,TextSize=12})
    padding(l,0,10)
    return{SetDesc=function(_,d)l.Text=str(d)end}
   end
   function S:AddSlider(id,cfg)
    local r=row(cfg.Title,52)
    text("TextLabel",r,cfg.Title,UDim2.new(1,-50,0,30))
    local val=text("TextLabel",r,"",UDim2.fromOffset(50,30),{AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),TextXAlignment=Enum.TextXAlignment.Right})
    local track=round(frame(r,UDim2.new(1,0,0,6),LINE,{Position=UDim2.fromOffset(0,34),Active=true}),3)
    local fill=round(frame(track,UDim2.fromScale(0,1),ACC),3)
    local c={Type="Slider"}
    function c:SetValue(v)v=math.clamp(math.floor((tonumber(v)or cfg.Default)+0.5),cfg.Min,cfg.Max)c.Value=v;val.Text=tostring(v)fill.Size=UDim2.fromScale((v-cfg.Min)/(cfg.Max-cfg.Min),1)task.spawn(cfg.Callback,v)end
    drag(track,function(pos)c:SetValue(cfg.Min+(cfg.Max-cfg.Min)*math.clamp((pos.X-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1))end)
    c:SetValue(cfg.Default)
    return control(id,c)
   end
   function S:AddInput(id,cfg)
    local r=row(cfg.Title,62)
    text("TextLabel",r,cfg.Title,UDim2.new(1,0,0,28))
    local t=round(text("TextBox",r,cfg.Default or"",UDim2.new(1,0,0,26),{Position=UDim2.fromOffset(0,28),BackgroundTransparency=0,BackgroundColor3=HOVER,ClearTextOnFocus=false,TextSize=12}))
    padding(t,8,0)
    local c={Type="Input",Value=cfg.Default or""}
    function c:SetValue(v)c.Value=tostring(v or"")t.Text=c.Value;task.spawn(cfg.Callback,c.Value)end
    on(t.FocusLost,function()c:SetValue(t.Text)end)
    return control(id,c)
   end
   function S:AddDropdown(id,cfg)
    local r=row(cfg.Title,0)r.AutomaticSize=Enum.AutomaticSize.Y;list(r)
    local top=frame(r,UDim2.new(1,0,0,38),nil,{LayoutOrder=1})
    text("TextLabel",top,cfg.Title,UDim2.new(1,-130,1,0))
    local b=round(text("TextButton",top,"",UDim2.fromOffset(122,26),{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),BackgroundTransparency=0,BackgroundColor3=HOVER,TextXAlignment=Enum.TextXAlignment.Center,TextSize=12}))
    local items=new("ScrollingFrame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Visible=false,LayoutOrder=2},r)list(items,2)
    local c={Type="Dropdown",Values=cfg.Values}
    local buttons={}
    local function chosen(v)if cfg.Multi then return c.Value[v]==true end;return c.Value==v end
    local function paint()
     if cfg.Multi then local n,last=0,nil;for k in pairs(c.Value)do n=n+1;last=k end;b.Text=n==0 and"Select"or n==1 and last or n.." selected"else b.Text=tostring(c.Value or"Select")end
     for v,x in pairs(buttons)do x.TextColor3=chosen(v)and ACC or TXT end
    end
    local function pick(v)
     if cfg.Multi then local t={}for k in pairs(c.Value)do t[k]=true end;t[v]=not t[v]or nil;c:SetValue(t)else items.Visible=false;c:SetValue(v)end
    end
    function c:SetValues(values)c.Values=values;for _,x in pairs(buttons)do x:Destroy()end;buttons={}
     for i,v in ipairs(values)do local x=round(text("TextButton",items,v,UDim2.new(1,-6,0,24),{BackgroundTransparency=0,BackgroundColor3=HOVER,TextSize=12,LayoutOrder=i}),6)padding(x,8,0)x.Activated:Connect(function()pick(v)end)buttons[v]=x end
     items.Size=UDim2.new(1,0,0,math.min(#values*26,156))paint()
    end
    function c:SetValue(v)
     if cfg.Multi then local t={}for k,s in pairs(type(v)=="table"and v or{})do if s then t[k]=true end end;c.Value=t else c.Value=v end
     paint()task.spawn(cfg.Callback,c.Value)
    end
    if cfg.Multi then c.Value={}else c.Value=cfg.Values[cfg.Default or 1]end
    c:SetValues(cfg.Values)
    on(b.Activated,function()items.Visible=not items.Visible end)
    return control(id,c)
   end
   return S
  end
  local W={}
  function W:SelectTab(i)self.current=i;for n,p in ipairs(pages)do p.page.Visible=n==i;p.button.BackgroundTransparency=n==i and 0 or 1;p.button.TextColor3=n==i and ACC or TXT;if n==i then title.Text=p.name end end end
  on(search:GetPropertyChangedSignal("Text"),function()
   local q=search.Text:lower()
   local function has(v)return tostring(v):lower():find(q,1,true)~=nil end
   local hits,boxes={},{}
   for _,r in ipairs(rows)do local ok=q==""or has(r.name)or has(r.section)or has(pages[r.page].name)r.frame.Visible=ok;if ok then hits[r.page]=true;boxes[r.box]=true end end
   for _,r in ipairs(rows)do r.box.Visible=boxes[r.box]==true end
   for n,p in ipairs(pages)do p.button.Visible=q==""or hits[n]==true end
   if q~=""and not hits[W.current]then for n=1,#pages do if hits[n]then W:SelectTab(n)break end end end
  end)
  function W:AddTab(t)
   local page=new("ScrollingFrame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=LINE,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Visible=false},body)
   local columns={}
   for i=1,2 do columns[i]=frame(page,UDim2.new(0.5,-18,0,0),nil,{Position=UDim2.new((i-1)*0.5,i==1 and 12 or 6,0,0),AutomaticSize=Enum.AutomaticSize.Y})list(columns[i],14)padding(columns[i],0,4)end
   local button=round(text("TextButton",nav,t.Title,UDim2.new(1,0,0,32),{BackgroundColor3=CARD,LayoutOrder=#pages+1}))
   padding(button,12,0)
   table.insert(pages,{page=page,button=button,name=t.Title})
   local index=#pages
   on(button.Activated,function()W:SelectTab(index)end)
   local T,n,info={},0,nil
   function T:AddSection(name)n=n+1;return section(columns[(n-1)%2+1],name,index)end
   function T:AddParagraph(cfg)info=info or T:AddSection("Status")return info:AddParagraph(cfg)end
   return T
  end
  return W
 end
 return ui
end)()local k=j:CreateWindow({Title="Nyxdevhz - "..h,SubTitle="",TabWidth=145,Size=UDim2.fromOffset(640,480),Acrylic=false,Theme="Amethyst",MinimizeKey=Enum.KeyCode.RightShift})local l={Main=k:AddTab({Title="Main",Icon="home"}),Star=k:AddTab({Title="Star",Icon="star"}),Modes=k:AddTab({Title="Modes",Icon="swords"}),Priority=k:AddTab({Title="Priority",Icon="list-ordered"}),Webhook=k:AddTab({Title="Webhook",Icon="send"}),Settings=k:AddTab({Title="Settings",Icon="settings"})}local m=l.Main:AddSection("Auto Farm")local n=l.Main:AddSection("Quest")local o=l.Star:AddSection("Stars")local p=l.Star:AddSection("Fighters")local q=l.Modes:AddSection("Raid")local r=l.Modes:AddSection("Trial")local s=l.Main:AddParagraph({Title="Status",Content="Waiting for game..."})local t=l.Main:AddParagraph({Title="Quest Status",Content="Off"})local u=l.Modes:AddParagraph({Title="Trial Status",Content="Waiting..."})local v=l.Modes:AddParagraph({Title="Raid Status",Content="Waiting..."})local w={farm=false,quest=false,smart=false,nearest=false,click=false,boost=false,ach=false,ticket=false,wheel=false,equip=false,unlock=false,trialJoin=false,trialFarm=false,trialClose=false,trialLeave=false,raidJoin=false,raidFarm=false,summon=false,fuse=false,sell=false,magnet=false}w.raidMaps={}w.raidAllowed=function(es)if not next(w.raidMaps)then return true end;local id=es and es.GetBeaconWorldId and es:GetBeaconWorldId()return id~=nil and w.raidMaps[id]==true end;local x=25;local y=type(getgenv)=="function"and getgenv()or _G;y.BoneHub={Config=w,Game=h}local function z(A,B,C,D,E)A:AddToggle(B,{Title=C,Description=E or"",Default=false,Callback=function(F)w[D]=F end})end;local G=setthreadidentity or setidentity or set_thread_identity or setthreadcontext or syn and syn.set_thread_identity;if not G then warn("[Nyxdevhz] Executor sem setthreadidentity")end;local function H()if G then pcall(G,8)end end;local I={}local J=false;local K,L=nil,0;local function M(N,O)if I[N]~=O then if J then print("[Nyxdevhz] Trial: "..tostring(O))end;H()N:SetDesc(O)I[N]=O end end;local function P(Q,R)H()j:Notify({Title=Q,Content=tostring(R),Duration=4})end;local S={}local T={}local function U(V,W)if T[V]~=W then T[V]=W;warn("[Nyxdevhz] Modulo "..V..": "..W)end end;local function X(D,V)if S[D]then return S[D]end;local Y=b;for Z in V:gmatch("[^/]+")do Y=Y and Y:FindFirstChild(Z)end;if not Y or not Y:IsA("ModuleScript")then U(V,"nao encontrado")return nil end;local _,a0=pcall(require,Y)H()if _ then S[D]=a0;return a0 end;U(V,"require falhou: "..tostring(a0))end;local function a1(a2)return X("s:"..a2,"Shared/Services/"..a2)end;local function a3(a2)return X("m:"..a2,"Shared/Modules/"..a2)end;local function a4(a2)return X("i:"..a2,"Shared/Information/"..a2)end;local function a5()local N=X("data","Packages/DataService")return N and N.client end;local function a6()local R=a5()if not R or not R._data then return nil end;local _,a7=pcall(R.get,R)return _ and type(a7)=="table"and a7 or nil end;local function a8()local R=e.Character;local a9=R and R:FindFirstChildOfClass("Humanoid")local aa=R and R:FindFirstChild("HumanoidRootPart")if R and a9 and a9.Health>0 and aa then return R,a9,aa end end;local ab={}local function ac(Z,ad)local ae=os.clock()if(ab[Z]or 0)>ae then return false end;ab[Z]=ae+ad;return true end;local function af(Q,D)if type(Q)~="table"then return false end;if Q[D]==true then return true end;for ag,F in pairs(Q)do if F==D then return true end end;return false end;local ah="Teleport"local ai="Teleport"local aj=12;local ak="DBZ"local al="DBZ"local am={}local an={}local ao={}local ap=nil;local aq={}local ar={}local as={}local fusePriority={}local fusePick=nil;local fuseStatus=l.Star:AddParagraph({Title="Fuse Priority / Status",Content="Atualize Fighters para ver a fila."})local at="Nearest"local au={"Raid","Trial","Quest","Farm","Star"}local av={Raid=1,Trial=2,Quest=3,Farm=4,Star=5}local aw=nil;local ax=nil;local ay=0;local az=0;local aA=nil;local aB=false;local aC=nil;local aD=0;local function aE(aF)if aA==aF then return end;local aG=ax;ax=nil;if aG and aG.Parent then local aH=a1("CombatService")if aH and aH.Network then pcall(function()if#aH:GetUnitsOn(aG)>0 then aH:WithdrawFrom(aG)end end)end end;aA=aF;aw=nil;az=az+1;aC=nil;local ag,a9,aa=a8()if a9 and aa then a9:MoveTo(aa.Position)end end;local function aI(aJ)if not aJ or not aJ.Parent then return nil end;if aJ:IsA("Model")then local aK=aJ.PrimaryPart or aJ:FindFirstChild("HumanoidRootPart")or aJ:FindFirstChildWhichIsA("BasePart")return aK and aK:IsA("BasePart")and aK.Position or nil elseif aJ:IsA("BasePart")then return aJ.Position end;return nil end;local function aL(aJ)if not aI(aJ)then return false end;local a9=aJ:FindFirstChild("Health")if a9 and(a9:IsA("NumberValue")or a9:IsA("IntValue"))and a9.Value<=0 then return false end;local aM=tonumber(aJ:GetAttribute("Health")or aJ:GetAttribute("HP"))if aM and aM<=0 then return false end;local aN=aJ:FindFirstChildOfClass("Humanoid")return not aN or aN.Health>0 end;local function aO()local aP=workspace:FindFirstChild("Wolrds")or workspace:FindFirstChild("Worlds")if not aP then return nil end;return aP:FindFirstChild("Trial")end;local function aQ()local aR=aO()if not aR then return nil end;local aS=aR:FindFirstChild("Runs")if not aS then return nil end;for ag,aT in ipairs(aS:GetChildren())do if aT:IsA("Model")or aT:IsA("Folder")then for ag,aU in ipairs(aT:GetChildren())do if aU.Name:match("^Rest%d+$")or aU.Name:match("^Wave%d+$")or aU.Name:match("^Run%d+$")then return aT end end;if aT.Name:match("^Lesser_%d+$")or aT.Name:match("^Run_%d+$")then return aT end end end;for ag,aT in ipairs(aS:GetChildren())do if aT:IsA("Model")or aT:IsA("Folder")then return aT end end;return nil end;local function aV()local aT=aQ()if not aT then return false,nil end;for ag,aU in ipairs(aT:GetChildren())do if aU.Name:match("^Rest%d+$")then return true,aU end end;return false,aT end;local function aW()local Q=a1("TrialService")if Q then for ag,aX in ipairs({"GetWave","GetOnda","GetCurrentWave"})do if type(Q[aX])=="function"then local _,a0=pcall(function()return Q[aX](Q)end)if _ and tonumber(a0)then return tonumber(a0)end end end end;local aY=b:FindFirstChild("AnimeFight")local aZ=aY and(aY:FindFirstChild("Trial")or aY:FindFirstChild("TrialEvent")or aY:FindFirstChild("EventTrial"))if aZ then local a_=tonumber(aZ:GetAttribute("Onda")or aZ:GetAttribute("Wave")or aZ:GetAttribute("WaveNumber"))if a_ then return a_ end end;local aT=aQ()if aT then for ag,aU in ipairs(aT:GetChildren())do local a2=aU.Name:match("^Rest(%d+)$")if a2 then return tonumber(a2)end;local b0=aU.Name:match("^Wave(%d+)$")if b0 then return tonumber(b0)end end end;local aR=aO()if aR then local a_=tonumber(aR:GetAttribute("Onda")or aR:GetAttribute("Wave"))if a_ then return a_ end end;return nil end;local function b1(b2)if not b2 then return false end;local N=b2.Parent;while N and N~=workspace do if N.Name:lower()=="trial"then return true end;if N.Parent and N.Parent.Name:lower()=="runs"then return true end;N=N.Parent end;return false end;local function b3(b2)if not b2 then return false end;if b2==e.Character then return true end;if a:GetPlayerFromCharacter(b2)then return true end;return false end;local function b4(b2)if not b2 or not b2:IsA("Model")or not b2.Parent then return false end;if b3(b2)then return false end;if not aL(b2)then return false end;if not aI(b2)then return false end;local b5=b2:FindFirstChild("Health")local aM=b2:GetAttribute("Health")or b2:GetAttribute("HP")local b6=c:HasTag(b2,"Attackable")local b7=b2:GetAttribute("Enemy")==true or b2:GetAttribute("IsEnemy")==true or b2:GetAttribute("Mob")==true;if b5 or aM or b6 or b7 then return true end;return false end;local function b8(b9)local ba,bb={},{}local function bc(b2)if not b2 or bb[b2]then return end;if not b4(b2)then return end;if b9 and not b1(b2)and not c:HasTag(b2,"Attackable")then return end;bb[b2]=true;table.insert(ba,b2)end;for ag,b2 in ipairs(c:GetTagged("Attackable"))do bc(b2)end;local bd={}if b9 then local aR=aO()if aR then table.insert(bd,aR)end else local aP=workspace:FindFirstChild("Wolrds")or workspace:FindFirstChild("Worlds")if aP then table.insert(bd,aP)end;for ag,Z in ipairs({"Enemies","Mobs","NPCs","Monsters"})do local be=workspace:FindFirstChild(Z)if be then table.insert(bd,be)end end end;for ag,aK in ipairs(bd)do for ag,b2 in ipairs(aK:GetDescendants())do if b2:IsA("Model")then bc(b2)end end end;if not b9 or#ba==0 then for ag,b2 in ipairs(workspace:GetChildren())do if b2:IsA("Model")then bc(b2)end end end;return ba end;local function bf(aK,bg,bh,bi,b9)local bj,bk;for ag,b2 in ipairs(b8(b9))do if not bg or af(bg,b2.Name)then local bl=aI(b2)if bl then local a7=(bl-aK.Position).Magnitude;local bm=a7;if bi and a7>bi then bm=math.huge end;if bh=="Highest Health"and bm~=math.huge then local b5=b2:FindFirstChild("Health")bm=-(b5 and b5.Value or 0)end;if bm~=math.huge and(not bk or bm<bk)then bj,bk=b2,bm end end end end;return bj end;local function bn(a9,bo)if aC and(aC-bo).Magnitude<8 and os.clock()-aD<5 then return end;aC=bo;aD=os.clock()az=az+1;local bp=az;task.spawn(function()local ag,aN,aK=a8()if not aK or aN~=a9 then return end;local V=d:CreatePath({AgentCanJump=true})local _=pcall(V.ComputeAsync,V,aK.Position,bo)if bp~=az or j.Unloaded then return end;local bq=_ and V.Status==Enum.PathStatus.Success and V:GetWaypoints()or nil;if not bq or#bq==0 then aN:MoveTo(bo)return end;for ag,br in ipairs(bq)do if bp~=az or j.Unloaded or aN.Health<=0 then return end;if br.Action==Enum.PathWaypointAction.Jump then aN.Jump=true end;aN:MoveTo(br.Position)local bs=os.clock()+3;while bp==az and os.clock()<bs and aN.Parent do local ag,ag,bt=a8()if not bt or(bt.Position-br.Position).Magnitude<4 then break end;task.wait(0.15)end end end)end;local function bu(bv,aH,bw,aa)if not bv then return false end;local bx=false;pcall(function()if aH and aH.Network and aH.SendTo then aH:SendTo(bv,true,true)bx=true end end)if not bx then pcall(function()if bw and bw.Network and bw.SendTo then bw:SendTo(bv)bx=true end end)end;pcall(function()if bw and bw.Network and bw.Attack then bw:Attack(bv)bx=true end end)pcall(function()if aH and aH.Network and aH.Attack then aH:Attack(bv)bx=true end end)pcall(function()if bw and bw.Network and bw.Fire then bw:Fire(bv)bx=true end end)pcall(function()local by=X("click","Shared/UI/HUD/ClickAttack")if by and by.Press then by.Press()bx=true end end)return bx end;local function bz(b2,a9,aa,bA,bB,bC)local aH=a1("CombatService")local bw=a1("UnitsService")if not aH or not aH.Network or not bw then M(s,"Waiting for combat system")return end;if#bw:GetWorldUnits()==0 then M(s,"Equip fighters to attack")return end;local N=aI(bA)if not N then aw=nil;return end;local a7=(aa.Position-N).Magnitude;if a7>aj and not bC then if bB=="Teleport"then if ac("move",0.2)then local bD=aa.Position-N;if bD.Magnitude<0.1 then bD=Vector3.new(0,0,1)else bD=bD.Unit end;b2:PivotTo(CFrame.lookAt(N+bD*math.max(3,aj-2)+Vector3.new(0,3,0),N))ab["afterTeleport"]=os.clock()+0.2 end else bn(a9,N)end;M(s,"Moving to "..bA.Name.." | "..math.floor(a7).." studs")return end;if os.clock()<(ab.afterTeleport or 0)then return end;if aw~=bA then aw=bA;ab.send=0 end;M(s,"Attacking "..bA.Name..(bC and" (no teleport)"or""))if ac("send",0.1)then local _=bu(bA,aH,bw,aa)if _ then ax=bA;ay=os.clock()end end end;local function bE(b2,a9,aa,bF,bh,bG)local a7=(aa.Position-bF).Magnitude;if a7<=bG then return true end;if bh=="Teleport"then if ac("move",0.2)then b2:PivotTo(CFrame.new(bF+Vector3.new(0,math.min(2,bG*0.4),0)))ab.afterTeleport=os.clock()+0.2 end else bn(a9,bF)end;return false end;local function bH(bI)local Q=a1("TravelService")if not Q or not Q.Network then M(s,"Waiting for TravelService")return false end;if Q:GetWorld()==bI then return true end;if not Q:IsUnlocked(bI)then M(s,"World locked: "..bI)return false end;if ac("travel",2)then local bJ=Q:Travel(bI)if bJ and bJ.Message then M(s,bJ.Message)end end;return false end;local function bK()local Q=a1("TravelService")if Q and Q.GetWorld then local _,b0=pcall(function()return Q:GetWorld()end)if _ and type(b0)=="string"and b0~=""then return b0 end end;return ak end;local function bL(bM)bM=math.max(0,math.ceil(bM))return("%02dm %02ds"):format(math.floor(bM/60),bM%60)end;local function bN()if e:GetAttribute("Trial")==true then return true end;local aR=aO()if aR and aR:FindFirstChild("Runs")and#aR.Runs:GetChildren()>0 then if bK()=="Trial"then return true end end;local aY=b:FindFirstChild("AnimeFight")local aZ=aY and(aY:FindFirstChild("Trial")or aY:FindFirstChild("TrialEvent"))if aZ and aZ:GetAttribute("Status")=="Partida"then return true end;local Q=a1("TrialService")if Q and Q.IsInRun then local _,a0=pcall(function()return Q:IsInRun()end)if _ and a0==true then return true end end;return false end;local function bO()if e:GetAttribute("Invasao")==true then return true end;local aa=a1("RaidsService")if aa and aa.IsInRaid then local _,a0=pcall(function()return aa:IsInRaid()end)if _ and a0==true then return true end end;return false end;local function bP()local bQ=bN()local Q=a1("TrialService")if Q then local bR=Q.GetPhase and Q:GetPhase()or nil;local bS=Q.GetRoom and tostring(Q:GetRoom())or nil;local bT=Q.GetSecondsLeft and tonumber(Q:GetSecondsLeft())or nil;if bR and bR~=""and bR~="-"and bR~="None"and bR~="Idle"then if bR=="Rest"or bR=="Waiting"or bR=="Countdown"then if bT and bT>0 then return"Opens in "..bL(bT).." | Room "..(bS or"0")end;return"Waiting | Room "..(bS or"0")elseif bR=="Run"or bR=="Active"or bR=="Fighting"then local bU=bT and bT>0 and" | "..bL(bT)or""return"Active"..bU.." | Room "..(bS or"0")elseif bT and bT>0 then return tostring(bR).." | "..bL(bT).." | Room "..(bS or"0")end end end;local aY=b:FindFirstChild("AnimeFight")local aZ=aY and(aY:FindFirstChild("Trial")or aY:FindFirstChild("TrialEvent")or aY:FindFirstChild("EventTrial"))if not aZ then aZ=workspace:FindFirstChild("Trial")or workspace:FindFirstChild("Portao")end;if aZ then local bV=aZ:GetAttribute("Status")or aZ:GetAttribute("State")or aZ:GetAttribute("Fase")local bW=workspace:GetServerTimeNow()local bX=tonumber(aZ:GetAttribute("Abre")or aZ:GetAttribute("NextOpen")or aZ:GetAttribute("OpenTime")or aZ:GetAttribute("Timer"))local a_=tonumber(aZ:GetAttribute("Onda")or aZ:GetAttribute("Wave"))local bS=aZ:GetAttribute("Room")or aZ:GetAttribute("Sala")or 0;if bQ then return"Active"..(a_ and" | Wave "..tostring(a_)or"").." | Room "..tostring(bS)end;if type(bV)=="string"then local bY=bV:lower()if bY=="aberta"or bY=="open"or bY=="aberto"then return"Open | Room "..tostring(bS)end;if bY=="partida"or bY=="running"or bY=="active"then return"Active"..(a_ and" | Wave "..tostring(a_)or"").." | Room "..tostring(bS)end;if bY=="vitoria"or bY=="victory"or bY=="complete"then return"Complete | Room "..tostring(bS)end;if bY=="fechada"or bY=="closed"then if bX and bX>bW then return"Opens in "..bL(bX-bW).." | Room "..tostring(bS)end;return"Closed | Room "..tostring(bS)end end;if bX and bX>bW then return"Opens in "..bL(bX-bW).." | Room "..tostring(bS)end;if a_ then return"Wave "..tostring(a_).." | Room "..tostring(bS)end end;return"Waiting for Trial"end;local function bZ(R,a9,aa)local b_=a1("QuestsService")local c0=a3("QuestState")local c1=a1("TravelService")local a7=a6()if not b_ or not b_.Network or not c0 or not c1 or not a7 then M(s,"Waiting for quests to load")return end;local c2=w.smart and c1:GetWorld()or al;if not bH(c2)then return end;local c3=c0.GetLineForWorld(c2)if not c3 then M(t,"Quest not found")return end;local c4=c0.GetStage(a7,c3)local c5=c0.GetCurrentQuest(a7,c3)M(t,c2 .." | "..(c5 and c5.DisplayName or"Completed").." | "..tostring(c4))if c4=="InProgress"and c5 then local c6=c0.GetActive(a7,c3)local c7={}for bA,c8 in pairs(c5.Targets)do if c0.GetKills(c6,bA,c8)<c8 then c7[bA]=true end end;if not next(c7)then M(s,"Waiting for quest update")return end;if not aw or not aL(aw)or not c7[aw.Name]then aw=bf(aa,c7,nil,nil,false)end;if aw then bz(R,a9,aa,aw,ah)else M(s,"Waiting for quest mob")end elseif c4=="Available"or c4=="ReadyToTurnIn"or c4=="ReadyToCollect"then local c9;for ag,ca in ipairs(c:GetTagged("QuestGiver"))do if ca:IsA("Model")and ca:GetAttribute("QuestLine")==c3 and ca.PrimaryPart then c9=ca;break end end;if not c9 then M(s,"Quest NPC not loaded")return end;if not bE(R,a9,aa,c9.PrimaryPart.Position,ah,20)then M(s,"Moving to quest NPC")return end;if os.clock()<(ab.afterTeleport or 0)or not ac("quest",3)then return end;local cb;if c4=="Available"then cb=b_:Start(c3)elseif c4=="ReadyToTurnIn"then cb=b_:TurnIn(c3,false)else cb=b_:Collect(c3)end;if cb and cb.Message then M(s,cb.Message)end elseif c4=="Done"then M(s,"Quests completed for this world")end end;local aP={"DBZ","Naruto","OnePiece","MHA"}local cc={"DBZ","Naruto","OnePiece","MHA"}local cd=m:AddDropdown("Mobs",{Title="Select Mobs",Values={"Load mobs"},Default={},Multi=true,AllowNull=true,Callback=function(F)am=type(F)=="table"and F or{}aw=nil end})local function ce()local c2=bK()local cf,bb={},{}for ag,b2 in ipairs(b8(false))do if not bb[b2.Name]then bb[b2.Name]=true;table.insert(cf,b2.Name)end end;if#cf==0 then local cg=a4("Enemies")if cg then for B,ch in pairs(cg)do local b0=type(ch)=="table"and(ch.World or ch.WorldId or ch.Area)or nil;if not b0 or b0==c2 then if not bb[B]then bb[B]=true;table.insert(cf,B)end end end end end;table.sort(cf)if#cf==0 then cf={"No mobs loaded"}end;return cf end;local function ci()local cf=ce()H()cd:SetValues(cf)local cj={}for ag,a2 in ipairs(cf)do cj[a2]=true end;local ck={}for Z,cl in pairs(am)do if cl and cj[Z]then ck[Z]=true end end;am=ck;cd:SetValue(am)end;m:AddButton({Title="Refresh Mobs",Callback=ci})m:AddDropdown("World",{Title="Select World",Values=aP,Default=1,Multi=false,Callback=function(F)ak=F;aw=nil;am={}cd:SetValue({})ci()end})m:AddDropdown("Movement",{Title="Select Movement Mode",Values={"Teleport","Walking"},Default=1,Multi=false,Callback=function(F)ah=F;aw=nil;az=az+1;aC=nil end})m:AddSlider("Distance",{Title="Farm Distance",Min=4,Max=200,Default=12,Rounding=0,Callback=function(F)aj=F end})z(m,"FarmEnabled","Auto Farm","farm")n:AddDropdown("QuestSelect",{Title="Select Quest",Values=cc,Default=1,Multi=false,Callback=function(F)al=F;aw=nil end})z(n,"QuestEnabled","Auto Quest","quest")z(n,"SmartQuest","Smart Auto Quest","smart","Quest from current world")z(m,"Nearest","Auto Attack Nearest","nearest")z(m,"Click","Auto Click","click")z(m,"BoostDPS","Boost DPS / Ultimate spam","boost","Forca recarga e tenta reduzir a pausa entre ultimates")local cm=l.Main:AddSection("Misc")z(cm,"Achievement","Auto Claim Achievements","ach")z(q,"RaidTicket","Auto Claim Ticket Raid","ticket")z(cm,"Wheel","Auto Spin Wheel","wheel")z(cm,"MerchantGift","Auto Claim Merchant Gift","merchant")z(cm,"EquipBest","Auto Equip Best","equip")z(cm,"Unlock","Auto Unlock Next World","unlock","May spend Yen to purchase a world")z(cm,"AutoMagnet","Auto Magnet (Infinite)","magnet")w.conn=l.Settings:AddSection("Conexao")w.conn:AddToggle("AntiAFK",{Title="Anti AFK",Description="Pula a cada 2 minutos",Default=true,Callback=function(F)w.antiafk=F end});
z(w.conn,"AutoReconnect","Auto Reconnect","reconnect","Volta para o jogo se a conexao cair")
game:GetService("GuiService").ErrorMessageChanged:Connect(function(msg)
 if not w.reconnect or j.Unloaded or w.reconnecting or not msg or msg==""then return end
 w.reconnecting=true
 task.spawn(function()
  for try=1,5 do
   task.wait(10)
   if not w.reconnect or j.Unloaded then break end
   pcall(function()game:GetService("TeleportService"):Teleport(game.PlaceId,e)end)
  end
  w.reconnecting=false
 end)
end);
local function antiInput()pcall(function()local vu=game:GetService("VirtualUser")vu:CaptureController()vu:ClickButton2(Vector2.new())end)end;
local idleConn=e.Idled:Connect(function()if w.antiafk and not j.Unloaded then antiInput()end end);
task.spawn(function()local last=os.clock()while not j.Unloaded do if w.antiafk and os.clock()-last>=120 then last=os.clock()antiInput()pcall(function()local _,hum=a8()if hum then hum.Jump=true;hum:ChangeState(Enum.HumanoidStateType.Jumping)end end)end;task.wait(1)end;idleConn:Disconnect()end);
cm:AddButton({Title="Diagnostico (ver F9)",Callback=function()local cn={}local function co(cp,bm)print("[Nyxdevhz] "..cp..": "..(bm and"OK"or"FALHOU"))if not bm then table.insert(cn,cp)end end;for ag,a2 in ipairs({"CombatService","UnitsService","TravelService","QuestsService","SummonService","RaidsService","TrialService"})do co(a2,a1(a2))end;co("DataService",a6())co("UnitStats",a3("UnitStats"))co("Units",a4("Units"))P("Diagnostico",#cn==0 and"Tudo carregou"or"Falhou: "..table.concat(cn,", "))end})cm:AddButton({Title="Redeem All Codes",Callback=function()task.spawn(function()local cq=a1("CodesService")if not cq or not cq.Network then P("Codes","Waiting for CodesService")return end;local cr=cq:GetUpdateCodes()if type(cr)~="table"then P("Codes","Code list unavailable")return end;for ag,cs in ipairs(cr)do if type(cs)=="table"and type(cs.Code)=="string"and cs.State=="Available"then cq:Redeem(cs.Code)task.wait(1)end end end)end})local ct="Mundo atual"local starPos=""o:AddDropdown("StarChoice",{Title="Selecionar Estrela",Values={"Mundo atual","DBZ","Naruto","OnePiece","MHA"},Default=1,Multi=false,Callback=function(F)ct=F end})z(o,"RemoteFarm","Atacar de longe + Star","combo","Usa os mobs da aba Main; teleporta so para coletar")z(o,"AutoStar","Auto Star","summon","Usa Yen; viaja ate a estrela e abre automaticamente")local cu=p:AddDropdown("Fighters",{Title="Bonecos que recebem o Fuse",Values={"Refresh fighters"},Default={},Multi=true,AllowNull=true,Callback=function(F)local incoming={}for cp,cl in pairs(type(F)=="table"and F or{})do if cl and aq[cp]then incoming[aq[cp]]=true end end;local shown={}for _,uid in pairs(aq)do shown[uid]=true end;for uid in pairs(an)do if not shown[uid]then incoming[uid]=true end end;for i=#fusePriority,1,-1 do local uid=fusePriority[i];if an[uid]and not incoming[uid]then table.remove(fusePriority,i)end end;for cp,cl in pairs(incoming)do if not an[cp]then table.insert(fusePriority,cp)end end;an=incoming;local lines="Fila de Fuse (ordem de clique):\n";local n=0;for _,uid in ipairs(fusePriority)do if an[uid]then n=n+1;local rec=(a6()or{}).Units and a6().Units[uid];lines=lines..n..". "..tostring(rec and rec.Name or "Boneco").." Lv."..tostring(rec and rec.Level or "?")..(uid==ap and " [ALVO ATUAL]"or "").."\n"end end;fuseStatus:SetDesc(n>0 and lines or "Nenhum boneco selecionado. Clique nos fighters para montar a fila.")end})local cw={"Common","Rare","Epic","Legendary","Mythical","Secret","Special","Raid"}p:AddDropdown("NormalRarity",{Title="Select Normal Rarities (Material)",Values=cw,Default={},Multi=true,AllowNull=true,Callback=function(F)ar=type(F)=="table"and F or{}end})p:AddDropdown("ShinyRarity",{Title="Select Shiny Rarities (Material)",Values=cw,Default={},Multi=true,AllowNull=true,Callback=function(F)as=type(F)=="table"and F or{}end})local function cx()local a7=a6()if not a7 or type(a7.Units)~="table"then P("Fighters","Dados do jogo nao carregaram")return end;local cy={}for ag,cz in pairs(a7.EquippedUnits or{})do cy[cz]=true end;local cA={}for cz,cB in pairs(a7.Units)do if type(cB)=="table"and type(cB.Name)=="string"then local O=cB.Name;if cB.Level then O=O.." Lv."..tostring(cB.Level)end;if cB.Shiny then O=O.." Shiny"end;if cy[cz]then O=O.." [equipado]"end;table.insert(cA,{uid=cz,text=O,first=cy[cz]and 0 or 1})end end;table.sort(cA,function(cC,cD)if cC.first~=cD.first then return cC.first<cD.first end;if cC.text~=cD.text then return cC.text<cD.text end;return tostring(cC.uid)<tostring(cD.uid)end)local cf,cE={},{}aq={}ao={}for cF,cs in ipairs(cA)do local cp=cF..". "..cs.text;aq[cp]=cs.uid;cf[cF]=cp;ao[cs.uid]=cF;if an[cs.uid]then cE[cp]=true end end;for i=#fusePriority,1,-1 do if not a7.Units[fusePriority[i]]or not an[fusePriority[i]]then table.remove(fusePriority,i)end end;for uid in pairs(an)do if not table.find(fusePriority,uid)then table.insert(fusePriority,uid)end end;H()cu:SetValues(cf)cu:SetValue(cE);pcall(function()j.Options.FusePriorityPick:SetValues(cf)end);local qtxt="Fila (ordem):\n";for i,uid in ipairs(fusePriority)do local rec=a7.Units[uid];qtxt=qtxt..i..". "..tostring(rec and rec.Name or "?").." Lv."..tostring(rec and rec.Level or "?")..(uid==ap and "  [ALVO ATUAL]"or "").."\n"end;fuseStatus:SetDesc(qtxt);P("Fighters",#cf.." bonecos na lista")end;p:AddButton({Title="Refresh Fighters",Callback=cx})
task.delay(3,function()local _,cG=pcall(cx)if not _ then warn("[Nyxdevhz] Fighters:",cG)end end)z(p,"AutoFuse","Auto Fuse","fuse","Consumes selected materials")z(p,"AutoSell","Auto Sell when ALL Max Lvl","sell","Sells only selected materials; check rarities")z(r,"JoinTrial","Auto Join","trialJoin","When open, tries to reach entrance and join")z(r,"TrialFarm","Auto Farm","trialFarm")r:AddDropdown("TrialMovement",{Title="Select Movement Mode",Values={"Teleport","Walking"},Default=1,Multi=false,Callback=function(F)ai=F;az=az+1;aC=nil end})r:AddDropdown("TrialTarget",{Title="Select Target Mode",Values={"Nearest","Highest Health","Selected Mobs"},Default=1,Multi=false,Callback=function(F)at=F;aw=nil end})z(r,"TrialClose","Auto Close Result","trialClose")z(r,"TrialLeave","Auto Leave at Wave","trialLeave","Leaves the Trial when current wave reaches the selected number")r:AddSlider("TrialLeaveWave",{Title="Leave Wave",Min=1,Max=50,Default=25,Rounding=0,Callback=function(F)x=math.floor(F)end})z(q,"RaidJoin","Auto Join Raid","raidJoin","Consumes a raid ticket; enters during last 20s")z(q,"RaidFarm","Auto Farm Raid","raidFarm")q:AddDropdown("RaidMaps",{Title="Raids para fazer (mapas)",Description="Nenhum marcado = todas",Values={"DBZ","Naruto","OnePiece","MHA"},Default={},Multi=true,AllowNull=true,Callback=function(F)w.raidMaps={}for k2,v2 in pairs(type(F)=="table"and F or{})do if v2 then w.raidMaps[k2]=true end end end})local cH="Teleport"q:AddDropdown("RaidMovement",{Title="Movement Mode",Values={"Teleport","Walking"},Default=1,Multi=false,Callback=function(F)cH=F;aw=nil;az=az+1;aC=nil end})local cI=l.Priority:AddSection("Activity Priority")l.Priority:AddParagraph({Title="How it works",Content="1 = highest priority. Ties follow Raid > Trial > Quest > Farm > Star. Ongoing activities resume after interruptions."})for ag,Z in ipairs(au)do local cJ=Z;cI:AddSlider("Priority"..cJ,{Title=cJ.." Priority",Description="1 = highest priority",Min=1,Max=5,Default=av[cJ],Rounding=0,Callback=function(F)av[cJ]=F end})end;local cK=l.Webhook:AddSection("Discord Webhook")local cL=""local cM=false;local cN=10;cK:AddInput("WebhookURL",{Title="Webhook URL",Default="",Finished=true,Callback=function(F)cL=tostring(F or"")end})cK:AddSlider("WebhookMinutes",{Title="Report interval (minutes)",Min=1,Max=60,Default=10,Rounding=0,Callback=function(F)cN=F end})cK:AddToggle("WebhookEnabled",{Title="Auto Report",Default=false,Callback=function(F)cM=F end})local function cO()if not(cL:match("^https://[%a%.]*discord%.com/api/webhooks/%d+/[%w_%-]+$")or cL:match("^https://[%a%.]*discordapp%.com/api/webhooks/%d+/[%w_%-]+$"))then return false,"Invalid URL"end;local cP=request or http_request or syn and syn.request;if type(cP)~="function"then return false,"Executor does not support HTTP"end;local Q=a1("TravelService")local cQ=f:JSONEncode({content="Nyxdevhz | "..h.." | World: "..tostring(Q and Q:GetWorld()or"-").." | Activity: "..tostring(aA or"Idle"),allowed_mentions={parse={}}})local _,cb=pcall(cP,{Url=cL,Method="POST",Headers={["Content-Type"]="application/json"},Body=cQ})if not _ then return false,"Failed to send"end;local cR=type(cb)=="table"and(cb.StatusCode or cb.Status)or nil;if type(cR)=="number"and(cR<200 or cR>=300)then return false,"HTTP "..tostring(cR)end;return true end;cK:AddButton({Title="Test Webhook",Callback=function()task.spawn(function()local _,cS=cO()P("Webhook",_ and"Sent"or cS)end)end})local function cT()local cU=e.Character;local cV=cU and cU:FindFirstChild("Head")if not cV then return end;local cW=workspace:FindFirstChild("GlobalCoins")if cW then for ag,cX in ipairs(cW:GetChildren())do if cX:IsA("Folder")or cX:IsA("Model")then for ag,cY in ipairs(cX:GetChildren())do if cY:IsA("BasePart")then cY.CFrame=cV.CFrame*CFrame.new(0,5,0)end end end end end;local function cZ(a2)a2=a2:lower()return a2:find("yen",1,true)or a2:find("coin",1,true)or a2:find("money",1,true)or a2:find("drop",1,true)or a2:find("loot",1,true)or a2:find("cash",1,true)or a2:find("gold",1,true)or a2:find("gem",1,true)or a2:find("reward",1,true)or a2:find("moeda",1,true)or a2:find("dinheiro",1,true)end;local c_=workspace:FindFirstChild("Effects")if c_ then for ag,Y in ipairs(c_:GetChildren())do if Y:IsA("BasePart")then if cZ(Y.Name)then Y.CFrame=cV.CFrame*CFrame.new(0,5,0)end elseif Y:IsA("Folder")or Y:IsA("Model")then for ag,d0 in ipairs(Y:GetDescendants())do if d0:IsA("BasePart")and cZ(d0.Name)then d0.CFrame=cV.CFrame*CFrame.new(0,5,0)end end end end end;for ag,Y in ipairs(workspace:GetChildren())do if Y:IsA("BasePart")and cZ(Y.Name)then Y.CFrame=cV.CFrame*CFrame.new(0,5,0)end end end;task.spawn(function()while not j.Unloaded do if w.magnet then local _,cG=pcall(cT)if not _ then warn("[Nyxdevhz] Magnet:",cG)end end;task.wait(0.05)end end)local d1={DBZ="GokuEgg",Naruto="NarutoEgg",OnePiece="OnePieceEgg",MHA="MHAEgg"}local d2;local function d3()if d2 and d2.Parent then return d2 end;local _,d4=pcall(function()return game:GetService("ReplicatedStorage").Packages._Index["colderthiago13_networker@0.3.4"].networker._remotes.SummonService.RemoteFunction end)if _ and d4 then d2=d4;return d2 end;local d5;pcall(function()for ag,a7 in ipairs(game:GetService("ReplicatedStorage"):GetDescendants())do if a7.Name=="RemoteFunction"and a7.Parent and a7.Parent.Name=="SummonService"then d5=a7;break end end end)d2=d5;return d2 end;local function d6(Z)local d7=#Z;local d8={1,0,4,79,112,101,110,1,10,d7}for cF=1,d7 do d8[#d8+1]=string.byte(Z,cF)end;local d9=buffer.create(#d8)for cF=1,#d8 do buffer.writeu8(d9,cF-1,d8[cF])end;return d9 end;local function da(aa,db)local dc;local dd={"SummonStar","Star","StarStation","Summon","StarPedestal"}for ag,de in ipairs(dd)do for ag,b2 in ipairs(c:GetTagged(de))do if b2:IsA("Model")and b2.Parent and b2.Name==db then dc=b2;break end end;if dc then break end end;if not dc then local df=db:lower()for ag,de in ipairs(dd)do for ag,b2 in ipairs(c:GetTagged(de))do if b2:IsA("Model")and b2.Parent and b2.Name:lower():find(df,1,true)then dc=b2;break end end;if dc then break end end end;if not dc then for ag,b2 in ipairs(workspace:GetDescendants())do if b2:IsA("Model")and b2.Name==db then dc=b2;break end end end;return dc end;local function dg(R,a9,aa)local dh=d3()if not dh then M(s,"Waiting for SummonService remote")return end;local c2=bK()if ct~="Mundo atual"then c2=ct;if not bH(c2)then return end end;local db=d1[c2]if not db then M(s,"No star mapped for "..tostring(c2))return end;local N=nil;local px,py,pz=starPos:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")if px and py and pz then N=Vector3.new(tonumber(px),tonumber(py),tonumber(pz))else local dc=da(aa,db)if dc then N=aI(dc)or dc:GetPivot().Position end end;if N then local a7=(aa.Position-N).Magnitude;if a7>15 then if ac("starMove",0.25)then R:PivotTo(CFrame.new(N+Vector3.new(0,8,0)))ab.afterTeleport=os.clock()+0.25 end;M(s,"Teleporting to star position | "..math.floor(a7).." studs")return end end;if os.clock()<(ab.afterTeleport or 0)then return end;local cq=a1("SummonService")if cq and cq.GetFreeSlots then local _,di=pcall(function()return cq:GetFreeSlots()end)if _ and type(di)=="number"and di<=0 then ab.summon=os.clock()+30;M(s,"Inventory full - tentando de novo em 30s")return end end;if not w.summoning and ac("summon",2)then w.summoning=true;task.spawn(function()local dj=d6(db)local _,a0=pcall(function()return dh:InvokeServer(dj,nil)end)if _ then M(s,"Open sent: "..db.." ("..c2 ..")")else M(s,"Remote failed: "..tostring(a0))ab.summon=os.clock()+5 end;w.summoning=false end)end end;local dk,dl;local dm=0;local dn=0;local dp=setmetatable({},{__mode="k"})local function dq(R,a9,aa)if ct~="Mundo atual"and ct~=ak then M(s,"Estrela e mobs precisam ser do mesmo mundo")return end;if os.clock()<dm then return end;local dr=dk and not aL(dk)if dk and not dr then local aH=a1("CombatService")if aH and aH.GetUnitsOn then local _,ds=pcall(function()return#aH:GetUnitsOn(dk)end)if _ and ds>0 then dn=os.clock()elseif _ and os.clock()-dn>4 then dr=true;dp[dk]=os.clock()+5;pcall(function()aH:WithdrawFrom(dk)end)end end end;if dr then print("[Nyxdevhz] Combo: alvo encerrado "..dk.Name)dk=nil;if dl then R:PivotTo(CFrame.new(dl+Vector3.new(0,3,0)))dm=os.clock()+1.5;M(s,"Coletando gold")return end end;if not dk then local bg=not w.nearest and am or nil;if bg and not next(bg)then M(s,"Select mobs first")else local bj;for ag,b2 in ipairs(b8(false))do local bl=aI(b2)if bl and(not bg or af(bg,b2.Name))and(dp[b2]or 0)<=os.clock()then local dt=(bl-aa.Position).Magnitude;if not bj or dt<bj then bj,dk=dt,b2 end end end;dn=os.clock()if not dk then M(s,"Esperando mob renascer")end end end;if dk then dl=aI(dk)local aH=a1("CombatService")local bw=a1("UnitsService")if aH and bw and ac("comboSend",0.5)then if bu(dk,aH,bw,aa)then ax=dk end end end;dg(R,a9,aa)end;local du={}local dv=nil;local function dw(dx,aa)local c1=a1("TravelService")return{activity=dx,world=c1 and c1:GetWorld(),cf=aa.CFrame,character=e.Character}end;local function dy(A)local dz=e:FindFirstChild("PlayerGui")for ag,Z in ipairs({"Game","Sections",A,"Main","Yes"})do dz=dz and dz:FindFirstChild(Z)end;local Y=dz;while Y and not Y:IsA("PlayerGui")do if Y:IsA("GuiObject")and not Y.Visible then return nil end;if Y:IsA("ScreenGui")and not Y.Enabled then return nil end;Y=Y.Parent end;return dz end;local dA=0;local function dB(A)local dC=dy(A)if not dC then return false end;if ac("popup"..A,2)then dA=dA+1;H()print("[Nyxdevhz] Clicando Sim em "..A)if type(firesignal)=="function"and dA%2==1 then pcall(firesignal,dC.Activated)pcall(firesignal,dC.MouseButton1Click)else pcall(function()local dD=game:GetService("GuiService"):GetGuiInset()local bl=dC.AbsolutePosition+dC.AbsoluteSize/2+dD;local dE=game:GetService("VirtualInputManager")dE:SendMouseButtonEvent(bl.X,bl.Y,0,true,game,0)task.wait(0.05)dE:SendMouseButtonEvent(bl.X,bl.Y,0,false,game,0)end)end end;return true end;local function dF()return os.date("*t").min%30<2 end;local function dG(dH)if not dH or not dH.Network then return false end;if dH:GetPhase()~="Open"then return false end;local bM=tonumber(dH:GetSecondsLeft())if not bM or bM<0 then return false end;if not(dH:HasPaid()or dH:HasTicket())then return false end;return bM<=20 end;local function dI(Z,Q,dH)if Z=="Raid"then if not w.raidJoin and not w.raidFarm then return false end;if bO()then return true end;if not w.raidAllowed(dH)then return false end;if w.raidJoin and dy("RaidTravel")then return true end;return dG(dH)elseif Z=="Trial"then if not w.trialJoin and not w.trialFarm then aB=false;return false end;if bN()then K=nil;return true end;if os.clock()<L then return false end;if w.trialJoin and(dy("TrialTravel")or dF())then return true end;return Q and(aB or Q:IsAtEntrance()or Q:IsAtDoor()or Q:IsDoorOpen("Lesser"))or false elseif Z=="Quest"then return w.quest or w.smart elseif Z=="Farm"then return w.farm or w.nearest or w.combo elseif Z=="Star"then return w.summon end;return false end;local function dJ(Q,dH)if bN()then if w.trialFarm or w.nearest then return"Trial"end;return nil end;if bO()then if w.raidFarm or w.nearest then return"Raid"end;return nil end;local dK=false;if Q and Q.IsInRun then pcall(function()dK=Q:IsInRun()end)end;if dK then aB=false;return w.trialFarm and"Trial"or nil end;if dH and dH.IsInRaid then local dL=false;pcall(function()dL=dH:IsInRaid()end)if dL then return w.raidFarm and"Raid"or nil end end;local bj;for ag,Z in ipairs(au)do if dI(Z,Q,dH)and(not bj or av[Z]<av[bj])then bj=Z end end;return bj end;local function dM(aF,aa)if aA==aF then return end;local I=aA;local dN;for cF=#du,1,-1 do if du[cF].activity==aF then dN=cF;break end end;if dN then dv=du[dN]for cF=#du,dN,-1 do du[cF]=nil end elseif aF and aF~="Farm"then du[#du+1]=dw(I,aa)dv=nil else du={}dv=nil end;aE(aF)end;local function dO(R,a9,aa)local dP=dv;if not dP then return true end;if dP.activity=="Farm"or dP.activity==nil then dv=nil;return true end;local c1=a1("TravelService")if dP.world and c1 and c1:GetWorld()~=dP.world then if not bH(dP.world)then M(s,"Returning to previous world: "..tostring(dP.world))return false end end;if not c1 and dP.world then M(s,"Waiting for previous world")return false end;R:PivotTo(dP.cf)ab.afterTeleport=os.clock()+0.2;dv=nil;M(s,"Previous position restored")return false end;local function dQ(R,a9,aa)local bg=not w.nearest and am or nil;if bg and not next(bg)then M(s,"Select mobs first")return end;local aH=a1("CombatService")local bw=a1("UnitsService")local dR=b8(bN())if#dR==0 then M(s,"No enemies nearby")return end;local ae=os.clock()local dS=false;if not aw or not aL(aw)or not aw:IsDescendantOf(workspace)or b3(aw)then dS=true elseif bg and not af(bg,aw.Name)then dS=true else local dT=0;pcall(function()dT=#bw:GetWorldUnits()end)local dU=0;if aH and aH.GetUnitsOn then pcall(function()dU=#aH:GetUnitsOn(aw)end)end;local dV=ae-(ay or 0)>0.5;if ax~=aw then dS=true elseif dU==0 then dS=true elseif dT>0 and dU<dT then dS=true elseif dV then dS=true end end;if dS then local dW=bf(aa,bg,nil,nil,bN())if dW then if dW~=aw then aw=dW;ax=nil;ab.send=0 end elseif not aw then M(s,"Waiting for nearby enemy")return end end;if not aw then return end;local N=aI(aw)if not N then aw=nil;return end;local a7=(aa.Position-N).Magnitude;M(s,"Attacking "..aw.Name.." | "..math.floor(a7).." studs")if ac("send",0.1)then local _=bu(aw,aH,bw,aa)if _ then ax=aw;ay=os.clock()end end end;local function dX()local dY=e:FindFirstChild("PlayerGui")if not dY then return false end;local function dZ(Y)if not Y then return""end;local Q=Y:IsA("TextLabel")and Y.Text or Y:IsA("TextButton")and Y.Text or""return tostring(Q):lower()end;local d_=false;for ag,Y in ipairs(dY:GetDescendants())do if Y:IsA("TextLabel")and Y.Visible then local Q=dZ(Y)if Q:find("confirma",1,true)or Q:find("prova de tempo",1,true)or Q:find("deseja participar",1,true)or Q:find("tem certeza",1,true)or Q:find("certeza",1,true)then d_=true;break end end end;if not d_ then return false end;for ag,Y in ipairs(dY:GetDescendants())do if Y:IsA("TextButton")and Y.Visible and Y.Active then local Q=dZ(Y)if Q:find("sim",1,true)or Q:find("confirmar",1,true)or Q:find("aceitar",1,true)or Q=="ok"then local e0=Y.BackgroundColor3;if e0.G>e0.R then if ac("confirmClick",0.8)then pcall(function()Y:Activate()end)pcall(function()local bl=Y.AbsolutePosition+Y.AbsoluteSize/2;local e1=game:GetService("VirtualInputManager")e1:SendMouseButtonEvent(bl.X,bl.Y,0,true,dY,0)task.wait(0.05)e1:SendMouseButtonEvent(bl.X,bl.Y,0,false,dY,0)end)end;return true end end end end;for ag,Y in ipairs(dY:GetDescendants())do if Y:IsA("TextButton")and Y.Visible and Y.Active then local Q=dZ(Y)if Q:find("sim",1,true)or Q:find("confirmar",1,true)or Q:find("aceitar",1,true)then if ac("confirmClick",0.8)then pcall(function()Y:Activate()end)pcall(function()local bl=Y.AbsolutePosition+Y.AbsoluteSize/2;local e1=game:GetService("VirtualInputManager")e1:SendMouseButtonEvent(bl.X,bl.Y,0,true,dY,0)task.wait(0.05)e1:SendMouseButtonEvent(bl.X,bl.Y,0,false,dY,0)end)end;return true end end end;return false end;local function e2()local bj,dt;local ag,ag,aa=a8()if not aa then return nil end;local bd={workspace:FindFirstChild("Portao"),workspace:FindFirstChild("Trial"),aO()}for ag,aK in ipairs(bd)do if aK then for ag,Y in ipairs(aK:GetDescendants())do if Y:IsA("ProximityPrompt")and Y.Enabled then local e3=Y.Parent;local N=e3 and(e3:IsA("BasePart")and e3.Position or aI(e3))if N then local a7=(N-aa.Position).Magnitude;if not bj or a7<dt then bj,dt=Y,a7 end end elseif Y:IsA("BasePart")and(Y.Name:lower():find("pad",1,true)or Y.Name:lower():find("portal",1,true)or Y.Name:lower():find("porta",1,true)or Y.Name:lower():find("entrada",1,true)or Y.Name:lower():find("trial",1,true))then local a7=(Y.Position-aa.Position).Magnitude;if not bj or a7<dt then bj,dt=Y,a7 end end end end end;return bj end;local function e4(R,e5,D)local e6=e5;for ag,a7 in ipairs(e5:GetDescendants())do local a2=a7.Name:lower()if a7:IsA("BasePart")and(a2:find("pad")or a2:find("zone")or a2:find("hit")or a2:find("touch"))then e6=a7;break end end;if ac(D,3)then local bl=e6:IsA("BasePart")and e6.Position or e6:GetPivot().Position;R:PivotTo(CFrame.new(bl+Vector3.new(0,3,0)))end end;local function e7(Q)for D,bm in pairs(Q._doors or{})do for ag,e8 in ipairs({D,bm})do if typeof(e8)=="Instance"and(e8:IsA("Model")or e8:IsA("BasePart"))then return e8 end end end end;local function e9(R,a9,aa)if bN()then return false end;if dB("TrialTravel")then M(s,"Trial: confirmando entrada")return true end;local Q=a1("TrialService")if not Q then M(s,"Trial: servico nao carregou")return true end;if Q:IsAtDoor()then if ac("trialDoor",1.5)then pcall(function()Q:Join()end)end;M(s,"Trial: entrando pela porta")elseif Q:IsAtEntrance()then if ac("trialEntrance",1.5)then local _,a0=pcall(function()return Q:EnterHub()end)print("[Nyxdevhz] Trial: EnterHub "..tostring(_).." "..tostring(type(a0)=="table"and a0.Message or a0))end;M(s,"Trial: na entrada")elseif bK()=="Trial"then local ea=e7(Q)if ea then e4(R,ea,"trialDoorMove")M(s,"Trial: indo para a porta")else M(s,"Trial: porta nao encontrada")end else if not bH("DBZ")then return true end;local aP=workspace:FindFirstChild("Worlds")local eb=aP and aP:FindFirstChild("DBZ")local ec=eb and eb:FindFirstChild("TimeTrialEntrance")if ec then e4(R,ec,"trialEntranceMove")M(s,"Trial: indo para a entrada no DBZ")else M(s,"Trial: entrada nao carregada")end end;return true end;local function ed(ee)if not ee then return nil end;local ef=ee:FindFirstChild("AltarBase",true)if ef then local eg=ef:FindFirstChildWhichIsA("ProximityPrompt",true)return ef,eg end;for ag,a7 in ipairs(ee:GetDescendants())do if a7:IsA("BasePart")and a7.Name:lower():find("altar",1,true)then return a7,a7:FindFirstChildWhichIsA("ProximityPrompt",true)end end;return nil end;local function eh(R,a9,aa)local ei,ee=aV()if not ei or not ee then return false end;local ef,eg=ed(ee)if not ef then M(s,"Rest: waiting for AltarBase")return true end;local ej=ef:IsA("BasePart")and ef.Position or ef:IsA("Model")and aI(ef)if not ej then M(s,"Rest: AltarBase has no position")return true end;local ek=eg and(eg.Parent:IsA("BasePart")and eg.Parent.Position or aI(eg.Parent))or ej;local a7=(aa.Position-ek).Magnitude;if a7>6 then if ac("restMove",0.4)then R:PivotTo(CFrame.new(ek+Vector3.new(0,3,0)))ab.afterTeleport=os.clock()+0.3 end;M(s,"Rest: teleporting to AltarBase")return true end;if os.clock()<(ab.afterTeleport or 0)then return true end;if eg and eg.Enabled then if ac("restPrompt",1.5)then pcall(function()eg:InputHoldBegin()task.delay(eg.HoldDuration+0.05,function()if eg.Parent then pcall(function()eg:InputHoldEnd()end)end end)end)end;M(s,"Rest: triggering AltarBase prompt")return true end;if ac("restTouch",1)then pcall(function()if type(firetouchinterest)=="function"and ef:IsA("BasePart")then firetouchinterest(aa,ef,0)firetouchinterest(aa,ef,1)end end)end;M(s,"Rest: AltarBase has no prompt")return true end;local function el()local dY=e:FindFirstChild("PlayerGui")if not dY then return nil end;local cf={"leave","sair","exit","quit","abandon"}for ag,Y in ipairs(dY:GetDescendants())do if Y:IsA("TextButton")and Y.Visible and Y.Active then local Q=tostring(Y.Text):lower()for ag,em in ipairs(cf)do if Q:find(em,1,true)then return Y end end end end;for ag,Y in ipairs(dY:GetDescendants())do if Y:IsA("TextButton")and Y.Visible and Y.Active then local a2=Y.Name:lower()for ag,em in ipairs(cf)do if a2:find(em,1,true)then return Y end end end end;return nil end;local function en(dC)if not dC then return false end;local _=pcall(function()dC:Activate()end)if _ then return true end;pcall(function()local dY=dC:FindFirstAncestorOfClass("ScreenGui")if dY then local bl=dC.AbsolutePosition+dC.AbsoluteSize/2;local e1=game:GetService("VirtualInputManager")e1:SendMouseButtonEvent(bl.X,bl.Y,0,true,dY,0)task.wait(0.05)e1:SendMouseButtonEvent(bl.X,bl.Y,0,false,dY,0)end end)return true end;local function eo(R,a9,aa)if not w.trialLeave then return false end;if not bN()then return false end;local ep=aW()if not ep then return false end;if ep<x then return false end;if dX()then M(s,"Confirming Trial leave (Yes)")return true end;local dC=el()if dC then if ac("trialLeaveBtn",1.5)then en(dC)M(s,"Leaving Trial at wave "..ep)end;return true end;local Q=a1("TrialService")if Q then for ag,aX in ipairs({"Leave","Exit","Quit","Abandon","LeaveTrial"})do if type(Q[aX])=="function"then if ac("trialLeaveRemote",2)then pcall(function()Q[aX](Q)end)end;M(s,"Leaving Trial via "..aX)return true end end end;M(s,"Waiting for Trial leave button")return true end;local function eq(R,a9,aa)if eo(R,a9,aa)then return end;if dX()then M(s,"Confirming Trial popup")return end;if eh(R,a9,aa)then return end;local aH=a1("CombatService")local bw=a1("UnitsService")if not aH or not aH.Network or not bw then M(s,"Waiting for Trial combat")return end;local bg=at=="Selected Mobs"and am or nil;if bg and not next(bg)then M(s,"Select Trial mobs first")return end;local dR=b8(true)if#dR==0 then M(s,"Waiting for Trial mob")return end;local ae=os.clock()local dS=false;if not aw or not aL(aw)or not aw:IsDescendantOf(workspace)or b3(aw)then dS=true elseif bg and not af(bg,aw.Name)then dS=true else local dT=0;pcall(function()dT=#bw:GetWorldUnits()end)local dU=0;if aH.GetUnitsOn then pcall(function()dU=#aH:GetUnitsOn(aw)end)end;local dV=ae-(ay or 0)>0.5;if ax~=aw then dS=true elseif dU==0 then dS=true elseif dT>0 and dU<dT then dS=true elseif dV then dS=true end end;if dS then local bh=at=="Highest Health"and"Highest Health"or nil;local dW=bf(aa,bg,bh,math.huge,true)if dW then if dW~=aw then aw=dW;ax=nil;ab.send=0 end elseif not aw then M(s,"Waiting for Trial mob")return end end;if not aw then return end;local N=aI(aw)if not N then aw=nil;return end;local a7=(aa.Position-N).Magnitude;if a7>math.max(6,aj)then if ai=="Teleport"then if ac("trialMove",0.2)then local bD=aa.Position-N;if bD.Magnitude<0.1 then bD=Vector3.new(0,0,1)else bD=bD.Unit end;R:PivotTo(CFrame.lookAt(N+bD*6+Vector3.new(0,3,0),N))ab.afterTeleport=os.clock()+0.2 end else bn(a9,N)end;M(s,"Trial: moving to "..aw.Name.." | "..math.floor(a7).." studs")return end;if os.clock()<(ab.afterTeleport or 0)then return end;M(s,"Trial: attacking "..aw.Name.." | "..math.floor(a7).." studs")if ac("send",0.1)then local _=bu(aw,aH,bw,aa)if _ then ax=aw;ay=os.clock()end end end;local function er(R,a9,aa,es)if dX()then M(s,"Confirming Raid popup (Yes)")return true end;if bO()then return false end;if dB("RaidTravel")then M(s,"Raid: confirmando entrada")return true end;if not es then M(s,"Waiting for RaidsService")return true end;if es:GetPhase()~="Open"then M(s,"Waiting for Raid to open")return true end;local bM=tonumber(es:GetSecondsLeft())if not bM or bM<0 or bM>20 then local cq=bM and math.max(0,math.floor(bM))or 0;M(s,"Waiting for Raid ("..cq.."s left, entering at 20s)")return true end;if es:IsAtBeacon()then M(s,"Entering Raid")if os.clock()>=(ab.afterTeleport or 0)and ac("raidJoin",1.5)then local cb=es:Enter()if cb and cb.Message then M(s,cb.Message)end end;return true end;local c2=es:GetBeaconWorldId()if not c2 then M(s,"Waiting for Raid data")return true end;if not bH(c2)then return true end;local et;for ag,cC in ipairs(c:GetTagged("RaidBeacon"))do if cC:IsA("Model")and cC:GetAttribute("Active")==true then local eu=cC:FindFirstChild("TargetRaid")if not eu or eu.Value==es:GetRaidId()then et=cC;break end end end;if not et then M(s,"Raid beacon not loaded")return true end;if cH=="Teleport"then if ac("raidBeacon",1)then R:PivotTo(CFrame.new(et:GetPivot().Position+Vector3.new(0,3,0)))ab.afterTeleport=os.clock()+0.3 end else bn(a9,et:GetPivot().Position)end;M(s,"Moving to Raid beacon")return true end;w.claimGift=function()
 local m=a1("MerchantService")
 if not m or not m.ClaimGift or bN()or bO()then return end
 local ok,left=pcall(function()return m:GetSecondsToGift()end)
 if not ok or(tonumber(left)or 1)>0 then return end
 local ok2,world=pcall(function()return m:GetWorldId()end)
 if not ok2 or type(world)~="string"or world==""or not ac("merchantTry",120)then return end
 local _,_,root=a8()if not root then return end
 local back,backWorld=root.CFrame,bK()
 local function go(target)for i=1,16 do if bH(target)then return true end;task.wait(0.5)end;return false end
 w.claiming=true
 local done,err=pcall(function()
  if not go(world)then return end
  local worlds=workspace:FindFirstChild("Worlds")
  local area=worlds and worlds:FindFirstChild(world)
  local spawnPart=area and area:FindFirstChild("MerchantSpawn",true)
  local char=a8()
  if not spawnPart or not char then warn("[Nyxdevhz] Merchant: ponto nao encontrado")return end
  char:PivotTo(spawnPart.CFrame+Vector3.new(0,4,0))
  task.wait(1.5)
  local result=m:ClaimGift()
  print("[Nyxdevhz] Merchant:",type(result)=="table"and result.Message or result)
  task.wait(1)
  if go(backWorld)then local c=a8()if c then c:PivotTo(back)end end
 end)
 w.claiming=false
 if not done then warn("[Nyxdevhz] Merchant:",err)end
end;local function ev()if w.claiming then return end;local R,a9,aa=a8()if not aa then M(s,"Waiting for character")return end;local Q=a1("TrialService")local es=a1("RaidsService")if(w.trialJoin or w.trialFarm or w.trialLeave or w.raidJoin or w.raidFarm)and(w.raidAllowed(es)or not dy("RaidTravel"))and dX()then M(s,"Confirmation popup accepted")end;if bN()and not(w.trialFarm or w.nearest)then dM("Trial",aa)M(s,"Farm paused during Trial")return end;if bO()and not(w.raidFarm or w.nearest)then dM("Raid",aa)M(s,"Farm paused during Raid")return end;local aF=dJ(Q,es)J=aF=="Trial"if aF=="Trial"and not bN()then K=K or os.clock()if os.clock()-K>90 then aB=false;K=nil;L=os.clock()+600;P("Trial","Nao consegui entrar; voltando ao farm")return end else K=nil end;dM(aF,aa)if not dO(R,a9,aa)then return end;if aF=="Raid"then if bO()then if w.nearest then dQ(R,a9,aa)elseif w.raidFarm then local aH=a1("CombatService")local bw=a1("UnitsService")if not aw or not aL(aw)or b3(aw)then local ew=es and es.GetRaid and es:GetRaid()or nil;local ex={}if es and es.IsShielded and es:IsShielded()and ew then for ag,bR in ipairs(ew.Phases or{})do for ag,bA in ipairs(bR.Enemies or{})do if bA.Id then ex[bA.Id]=true end end end else local ey=es and es.GetBossId and es:GetBossId()or ew and ew.Boss;if ey then ex[ey]=true end end;aw=bf(aa,next(ex)and ex or nil,nil,500,false)end;if aw then bz(R,a9,aa,aw,cH)else M(s,"Waiting for Raid boss")end else dQ(R,a9,aa)end;return end;if er(R,a9,aa,es)then return end elseif aF=="Trial"then if not bN()then if e9(R,a9,aa)then return end;return end;if w.trialFarm then eq(R,a9,aa)elseif w.nearest then dQ(R,a9,aa)end elseif aF=="Quest"then bZ(R,a9,aa)elseif aF=="Farm"then if not bH(ak)then return end;if w.combo then dq(R,a9,aa)elseif w.nearest then dQ(R,a9,aa)if w.summon and(ct=="Mundo atual"or ct==ak)then dg(R,a9,aa)end else local bg=am;if bg and not next(bg)then M(s,"Select mobs first")return end;if not aw or not aL(aw)or b3(aw)or bg and not af(bg,aw.Name)then aw=bf(aa,bg,nil,nil,false)end;if aw then bz(R,a9,aa,aw,ah,false)else M(s,"Waiting for selected mob")end end elseif aF=="Star"then if w.nearest then dQ(R,a9,aa)end;dg(R,a9,aa)else M(s,"Off")end end;local function eF(record,stats) local level=tonumber(record and (record.Level or record.level or record.Lvl or record.LevelNumber)); if level then return level>=55 end; if stats and type(stats.IsMaxLevel)=="function" then local ok,result=pcall(stats.IsMaxLevel,record); if ok then return result==true end end; return false end;local function ez()local ch=a6()local eA=a4("Units")local eB=a3("UnitStats")local bw=a1("UnitsService")if not ch or type(ch.Units)~="table"or type(ch.EquippedUnits)~="table"or not eA or not eB or not bw or not bw.Network then P("Fuse/Sell","Dados do jogo nao carregaram (veja F9)")return end;local cy={}for ag,cz in pairs(ch.EquippedUnits)do if type(cz)=="string"then cy[cz]=true end end;local ex,eC,eD={},{},0;for cz,eE in pairs(ch.Units)do if type(cz)=="string"and type(eE)=="table"and eA[eE.Name]then eD=eD+1;if an[cz]then table.insert(ex,{uid=cz,record=eE})elseif eE.Locked~=true and not cy[cz]then local eF=eA[eE.Name].Rarity;local bg=eE.Shiny and as or ar;if eF and af(bg,eF)then table.insert(eC,cz)end end end end;if#ex==0 then P("Fuse/Sell","Escolha os bonecos que recebem o fuse (Refresh Fighters)")return end;if#eC==0 or eD<=1 then P("Fuse/Sell","Sem material: marque raridades; equipados e travados nao contam")return end;table.sort(ex,function(eG,d9)local p1=table.find(fusePriority,eG.uid)or ao[eG.uid]or math.huge;local p2=table.find(fusePriority,d9.uid)or ao[d9.uid]or math.huge;if p1~=p2 then return p1<p2 end;return tostring(eG.uid)<tostring(d9.uid)end)local aw,eH=nil,true;for ag,cC in ipairs(ex)do if not eF(cC.record,eB)then aw=aw or cC.uid;eH=false end end;for ag,cC in ipairs(ex)do if cC.uid==ap and not eF(cC.record,eB)then aw=cC.uid end end;if aw and aw~=ap then ap=aw;P("Auto Fuse","Alvo atual: "..tostring(ch.Units[aw]and ch.Units[aw].Name or ao[aw]or"?").." | prioridade "..tostring(table.find(fusePriority,aw)or ao[aw]or"?"))end;local eI={}for cF=1,math.min(#eC,20,eD-1)do eI[cF]=eC[cF]end;if#eI==0 then return end;if w.fuse and aw and os.clock()>=(w.fuseRetry or 0)then local cb=bw:Fuse(eI,aw)if type(cb)~="table"or cb.Refusal then w.fuseRetry=os.clock()+60;P("Auto Fuse",tostring(type(cb)=="table"and cb.Refusal or"Error").." - nova tentativa em 60s")end elseif w.sell and eH and os.clock()>=(w.sellRetry or 0)then local cb=bw:MassSell(eI)if type(cb)~="table"or cb.Refusal then w.sellRetry=os.clock()+60;P("Auto Sell",tostring(type(cb)=="table"and cb.Refusal or"Error").." - nova tentativa em 60s")end end end;local function eJ()local a7=a6()local eK=a3("AchievementProgress")local eL=X("statsPanel","Shared/UI/Stats/Panel")if not a7 or not eK or not eL or not eL.Network then return end;for ag,c5 in ipairs(eK.List)do if eK.CanClaim(c5,a7)and ac("achievement:"..c5.Id,30)then eL.Network:fetch("Claim",c5.Id)break end end end;local function eM()local c1=a1("TravelService")if not c1 or not c1.Network or not a6()then return end;local bt=c1:GetWorld()for cF=1,#aP-1 do if bt==aP[cF]then local eN=aP[cF+1]if not c1:IsUnlocked(eN)then local aa=c1:PurchaseWorld(eN)if aa and aa.Message then P("World",aa.Message)end end;return end end end;local function eO()M(u,bP())local aa=a1("RaidsService")if aa then local b5,eP=aa:GetBossHealth()local bR=aa:GetPhase()local bT=tonumber(aa:GetSecondsLeft())or 0;local eQ=""if bR=="Open"then if bT>20 then eQ=" | Entering in "..bL(bT-20)else eQ=" | Entry window OPEN"end end;M(v,"Phase: "..tostring(bR).." | Boss: "..tostring(aa:GetBossId()or"-").." | HP: "..tostring(b5).."/"..tostring(eP).." | Time: "..math.floor(bT).."s"..eQ)end end;task.spawn(function()while not j.Unloaded do local _,cG=pcall(ev)if not _ then M(s,"Farm error; check console")warn("[Nyxdevhz] Farm:",cG)end;task.wait(0.1)end;az=az+1 end)task.spawn(function()while not j.Unloaded do local _,cG=pcall(function()if w.click or w.boost or w.nearest or w.trialFarm or w.raidFarm then local by=X("click","Shared/UI/HUD/ClickAttack")if by and by.Press then by.Press()else local combat=a1("CombatService")if combat and combat.Network then pcall(function()combat:Click()end)end end end end)if not _ and ac("errClick",15)then warn("[Nyxdevhz] Click:",cG)end;task.wait(w.boost and 0.03 or 0.1)end end)task.spawn(function()while not j.Unloaded do local _,cG=pcall(function()eO()if cM and ac("webhook",cN*60)then task.spawn(function()local _,cS=cO()if not _ then warn("[Nyxdevhz] Webhook:",cS)end end)end;if w.ach and ac("ach",2)then eJ()end;if w.merchant and ac("merchant",30)then w.claimGift()end;if w.ticket and ac("ticket",30)then local aa=a1("RaidsService")if aa and aa.Network and aa:GetSecondsToClaim()<=0 then aa:ClaimDailyTicket()end end;if w.equip and ac("equip",60)then local cB=a1("UnitsService")if cB and cB.Network then cB:EquipBest()end end;if w.unlock and ac("unlock",30)then eM()end;if w.trialClose then local dY=e:FindFirstChild("PlayerGui")local eR=dY and dY:FindFirstChild("Game")local cX=eR and eR:FindFirstChild("Trial")local cb=cX and cX:FindFirstChild("Results")if cb and cb.Visible then local eS=X("trialResults","Shared/UI/Trial/Results")if eS then eS:Hide()end end end;if w.wheel and ac("wheel",15)then local b0=X("dailyWheel","Shared/UI/DailySpin/Wheel")if b0 and b0.Network and b0:CanSpin()then b0:_spin()end end end)if not _ then warn("[Nyxdevhz] Features:",cG)end;task.wait(1)end end)task.spawn(function()while not j.Unloaded do if(w.fuse or w.sell)and ac("inventory",8)then local _,cG=pcall(ez)if not _ then warn("[Nyxdevhz] Inventory:",cG)end end;task.wait(1)end end)task.spawn(function()local _,cG=pcall(function()end);
local killSection=l.Settings:AddSection("Encerrar script")
killSection:AddButton({Title="Kill Script / Fechar tudo",Description="Para os loops e fecha a interface",Callback=function()
 j.Unloaded=true;az=az+1
 pcall(function()if idleConn then idleConn:Disconnect()end end)
 pcall(function()if k and k.Destroy then k:Destroy()end end)
 pcall(function()if j and j.Unload then j:Unload()end end)
  pcall(function()y.BoneHub=nil end)
 y.BoneHubRunning=nil
end})
local cfgSection=l.Settings:AddSection("Configuracao salva")
cfgSection:AddDropdown("Theme",{Title="Cor da interface",Values={"Laranja","Roxo","Branco","Preto","Sakura","Vermelho"},Default=1,Multi=false,Callback=function(F)j:SetTheme(F)end})
cfgSection:AddParagraph({Title="Auto save / auto load",Content="Suas opcoes sao salvas sozinhas e carregadas ao executar."})if not _ then warn("[Nyxdevhz] Settings:",cG)end end)ci()
task.spawn(function()
 if type(writefile)~="function"or type(readfile)~="function"or type(isfile)~="function"then P("Config","Seu executor nao permite salvar arquivos")return end
 local file="BoneHub_config_"..tostring(game.PlaceId).."_"..tostring(e.UserId)..".json"
 local skip={InterfaceTheme=true,AcrylicToggle=true,TransparentToggle=true,MenuKeybind=true,Fighters=true}
 task.wait(5)
 local started=os.clock()
 while not a6()and os.clock()-started<60 and not j.Unloaded do task.wait(1)end
 local data
 if isfile(file)then
  local ok,r=pcall(function()return f:JSONDecode(readfile(file))end)
  if ok and type(r)=="table"and type(r.options)=="table"then data=r else pcall(function()writefile(file..".bak",readfile(file))end)P("Config","Arquivo salvo invalido, copia em .bak")end
 end
 if data then
  local o=data.options
  local function set(id)
   local opt=j.Options[id]
   if opt and o[id]~=nil then local ok,err=pcall(function()opt:SetValue(o[id])end)if not ok then warn("[Nyxdevhz] Config "..id..":",err)end end
  end
  H()
  set("World")
  for id in pairs(o)do if not skip[id]and id~="World"and id~="Mobs"and type(o[id])~="boolean"then set(id)end end
  if type(o.Mobs)=="table"then
   local list,seen=ce(),{}
   for _,n in ipairs(list)do seen[n]=true end
   for n in pairs(o.Mobs)do if not seen[n]then table.insert(list,n)end end
   H()cd:SetValues(list)set("Mobs")
  end
  if type(data.fighters)=="table"then
   for _,uid in ipairs(data.fighters)do an[uid]=true;table.insert(fusePriority,uid)end
   pcall(cx)
  end
  if type(data.priority)=="table"then fusePriority={};for _,uid in ipairs(data.priority)do if type(uid)=="string"then table.insert(fusePriority,uid)end end;pcall(cx)end
  for id in pairs(o)do if not skip[id]and type(o[id])=="boolean"then set(id)end end
  P("Config","Configuracao carregada")
 end
 local last
 while not j.Unloaded do
  pcall(function()
   local o={}
   for id,opt in pairs(j.Options)do
    if not skip[id]and(opt.Type=="Toggle"or opt.Type=="Slider"or opt.Type=="Dropdown"or opt.Type=="Input")then o[id]=opt.Value end
   end
   local fighters={}
   for _,uid in ipairs(fusePriority)do if an[uid]then table.insert(fighters,uid)end end
   for uid in pairs(an)do if not table.find(fighters,uid)then table.insert(fighters,uid)end end
   local priority={}for _,uid in ipairs(fusePriority)do table.insert(priority,uid)end;local txt=f:JSONEncode({options=o,fighters=fighters,priority=priority})
   if txt~=last then writefile(file,txt)last=txt end
  end)
  task.wait(3)
 end
end);
task.spawn(function()
 local skillModule=nil
 local originalRecovery=nil
 while not j.Unloaded do
  pcall(function()
   skillModule=skillModule or X("boostskills","Shared/Modules/UnitSkills")
   if skillModule and type(skillModule.GetRecoverySeconds)=="function" and not originalRecovery then
    originalRecovery=skillModule.GetRecoverySeconds
   end
   if w.boost and skillModule and originalRecovery then
    local combatConfig=X("boostconfig","Shared/Configs/CombatConfig")
    if combatConfig and combatConfig.Attack and type(skillModule.GetAttackSpeed)=="function" then
     skillModule.GetRecoverySeconds=function(unit,skill)
      local speed=skillModule.GetAttackSpeed(unit)
      if type(speed)~="number" or speed<=0 then return originalRecovery(unit,skill) end
      return combatConfig.Attack.IntervalSeconds/speed
     end
    end
   elseif skillModule and originalRecovery then
    skillModule.GetRecoverySeconds=originalRecovery
   end
  end)
  task.wait(0.35)
 end
 if skillModule and originalRecovery then pcall(function() skillModule.GetRecoverySeconds=originalRecovery end) end
end)
task.spawn(function()
 local attacks=nil
 local originalAttack=nil
 local config=nil
 local skillModule=nil
 while not j.Unloaded do
  pcall(function()
   attacks=attacks or X("boostattacks","Shared/Services/CombatService/Modules/UnitAttacks")
   config=config or X("boostconfig2","Shared/Configs/CombatConfig")
   skillModule=skillModule or X("boostskills2","Shared/Modules/UnitSkills")
   if attacks and type(attacks._attack)=="function" and not originalAttack then
    originalAttack=attacks._attack
   end
   if w.boost and attacks and originalAttack and config and config.Attack and skillModule and type(skillModule.GetAttackSpeed)=="function" then
    attacks._attack=function(self,unit,enemy)
     local result=originalAttack(self,unit,enemy)
     local speed=skillModule.GetAttackSpeed(unit)
     if type(speed)=="number" and speed>0 then
      return config.Attack.IntervalSeconds/speed
     end
     return result
    end
   elseif attacks and originalAttack then
    attacks._attack=originalAttack
   end
  end)
  task.wait(0.35)
 end
 if attacks and originalAttack then pcall(function() attacks._attack=originalAttack end) end
end)
k:SelectTab(1)
do
 local env=type(getgenv)=="function"and getgenv()or _G
 env.BoneHubRunning=true
 local queue=queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport
 local queued=false
 if queue then
  game:GetService("Players").LocalPlayer.OnTeleport:Connect(function()
   if queued or not env.BoneHubRunning then return end
   queued=true
   pcall(queue,'loadstring(game:HttpGet("https://raw.githubusercontent.com/Nyxdevhz/bonehub/main/bonehub.lua"))()')
  end)
 else
  warn("[Nyxdevhz] Executor sem queue_on_teleport: use a pasta autoexec")
 end
end
