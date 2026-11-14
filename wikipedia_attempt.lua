-- Author: Contributer557 (me)

-- This was a personal work to standardize conjugation in Tunisian where Arabic verb form notations are stripped away and a new concept of "groups" or "categories" have been introduced which will account for all inherited, nativized, learned and non-adapted verbs. They are CVCC, CCVV, CCVC, CVVC, V1, V2, V3

-- The code uses an alternative standardized spelling designed by me, of course, then converts it to Wiktionary aeb spelling and a readable version of Arabic too with repurposing tashkil for the many missing vowel sounds.

-- The code accounts for conjugations in the active, passive, causative and passive causative voices as well as (under construction; the theory still developping) participles and verbal nouns

local p = {}

local V = { ['a']=true, ['e']=true, ['i']=true, ['o']=true, ['u']=true, ['ü']=true}

local C = {
    ['b']=true, ['d']=true, ['f']=true, ['g']=true, ['h']=true, 
    ['j']=true, ['k']=true, ['l']=true, ['m']=true, ['n']=true,
	['p']=true, ['q']=true, ['r']=true, ['s']=true, ['t']=true,
	['v']=true, ['w']=true, ['y']=true, ['z']=true, ['ḏ']=true,
	['ḡ']=true, ['ʕ']=true, ['ʔ']=true, ['ḥ']=true, ['ḵ']=true,
	['š']=true, ['ṯ']=true, ['ḍ']=true, ['ṣ']=true, ['ṭ']=true,
	['ẓ'] = true
}

local c={['b']='ب', ['d']='د', ['f']='ف', ['g']='ڨ', ['h']='ه', ['j']='ج', ['k']='ك', ['l']='ل', ['m']='م', ['n']='ن', ['p']='پ', ['q']='ق', ['r']='ر', ['s']='س', ['t']='ت', ['v']='ڥ', ['w']='و', ['y']='ي', ['z']='ز', ['ḏ']='ذ', ['ḡ']='غ', ['ʕ']='ع', ['ʔ']='ء', ['ḥ']='ح', ['ḵ']='خ', ['š']='ش', ['ṯ']='ث', ['ḍ']='ض', ['ṣ']='ص', ['ṭ']='ط',['ẓ']='ظ'}

local v={['a']='َ',['e']='ِ',['ä']='ً',['i']='ٍ',['o']='ُ',['u']='ٰ',['í']='ِيّ',['ú']='ُوّ',['ü']='ٌ'}

local long={['ََ']='َا',['ِِ']='ِا',['ٍٍ']='ِي',['ُُ']='ُا',['ٌٌ']='ٌو',['ُٰ']='ُو', ['ٌٌ']='ٌو'}

local final={['ِ']='ا',['ُ']='ُو',['ٍ']='ِي',['َ']='َا'}

local conv = {['a']='َ',['e']='ِ',['ä']='ً',['i']='ٍ',['o']='ُ',['u']='ٰ',['í']='ِيّ',['ú']='ُوّ', ['ü']='ٌ',['b']='ب', ['d']='د', ['f']='ف', ['g']='ڨ', ['h']='ه', ['j']='ج', ['k']='ك', ['l']='ل', ['m']='م', ['n']='ن', ['p']='پ', ['q']='ق', ['r']='ر', ['s']='س', ['t']='ت', ['v']='ڥ', ['w']='و', ['y']='ي', ['z']='ز', ['ḏ']='ذ', ['ḡ']='غ', ['ʕ']='ع', ['ʔ']='ء', ['ḥ']='ح', ['ḵ']='خ', ['š']='ش', ['ṯ']='ث', ['ḍ']='ض', ['ṣ']='ص', ['ṭ']='ط',['ẓ']='ظ'}

local RAA = {
    {"riit","riit","raa","raat","riine","riito","raao"},
    {"nra","tra","yra","tra","nraao","traao","yraao"},
    {"raa","raao"}
}

local JEE = {
    {"jiit","jiit","jee","jeet","jiine","jiito","jeeo"},
    {"nji","tji","yji","tji","njiio","tjiio","yjiio"},
    {"iije","iijeeo"}
}

local BEE = {
	{"biit", "biit", "bee", "beet", "biine", "biito", "beeo"},
	{"neebe", "teebe", "yeebe", "teebe", "neebeeo", "teebeeo", "yeebeeo"},
	{"eebe", "eebeeo"}
}

local Common = {
    {"{t}t","{t}t","{v}","{u}t","{p}ne","{p}to","{q}o"},
    {"n{s}","t{s}","y{s}","t{s}","n{r}o","t{r}o","y{r}o"},
    {"{s}","{r}o"}
}

local KLEE = {
    {"kliit","kliit","klee","kleet","kliine","kliito","kleeo"},
    {"neekel","teekel","yeekel","teekel","neeklo","teeklo","yeeklo"},
    {"koul","koulo"}
}

local KDEE = {
    {"ḵḏiit","ḵḏiit","ḵḏee","ḵḏeet","ḵḏiine","ḵḏiito","ḵḏeeo"},
    {"neeḵeḏ","teeḵeḏ","yeeḵeḏ","teeḵeḏ","neeḵḏo","teeḵḏo","yeeḵḏo"},
    {"ḵouḏ","ḵouḏo"}
}

local WQOF = {
    {"wqoft","wqoft","wqof","woqfet","wqofne","wqofto","woqfo"},
    {"neeqef","teeqef","yeeqef","teeqef","neeqfo","teeqfo","yeeqfo"},
    {"eeqef","eeqfo"}
}

local f_dict = { ["klee"] = KLEE, ["ḵḏee"] = KDEE, ["raa"] = RAA, ["jee"] = JEE, ["wqof"] = WQOF, ["bee"] = BEE}

local g = {
    ["oa"] = {'o','aa'}, ["oi"] = {'o','ii'}, ['ee'] = {'e','ee'}, ['ou'] = {'o','ou'}, ['ei'] = {'e','ii'}}

local gc={["oa"]='w',["oi"]='y',['ee']='y',['ou']='w',['ei']='y'}
	
local fc={['raa']='warra',['jee']='jayye',['klee']='wakkel',['ḵḏee']='waḵḵeḏ'}

local function split_chars(str)
    if not str then return {} end
    local chars = {}
    for char in mw.ustring.gmatch(str, ".") do
        table.insert(chars, char)
    end
    return chars
end


local function categorize(verb,t)
	if t == nil then t = true end
	local v_len = mw.ustring.len(verb)
	if v_len >= 4 and t then
		if mw.ustring.sub(verb,1,3)=='sta' and C[mw.ustring.sub(verb,4,4)] then
			return 'P' .. categorize(mw.ustring.sub(verb,4),false)
		elseif (mw.ustring.sub(verb,1,2) == 'st' or mw.ustring.sub(verb,1,2) == 'te') and C[mw.ustring.sub(verb,3,3)] then
			return 'P' .. categorize(mw.ustring.sub(verb,3),false)
		elseif mw.ustring.sub(verb,1,1) == 't' and C[mw.ustring.sub(verb,2,2)] then
			return 'P' .. categorize(mw.ustring.sub(verb,2),false)
		end
	end
    if verb == 'raa' or verb == "bee" then return 'CCVV' end
    if verb == 'jee' then return 'CVVC' end
    
    if v_len == 4 and C[mw.ustring.sub(verb,1,1)] then
        local chars = split_chars(verb)
        local pattern = ""
        for _, char in ipairs(chars) do
            if C[char] then pattern = pattern .. 'C' else pattern = pattern .. 'V' end
        end
        return pattern
    else
        local last1 = mw.ustring.sub(verb, -1, -1)
        local last2 = mw.ustring.sub(verb, -2, -2)
        local last3 = mw.ustring.sub(verb, -3, -3)
        
        if V[last1] and C[last2] then return 'V1' end
        if V[last2] and C[last1] then
            if C[last3] then return 'V2' else return 'V3' end
        end
        return ''
    end
end

local function format_pattern(template, context)
    return (mw.ustring.gsub(template, "{(.-)}", function(key)
        return tostring(context[key] or "{" .. key .. "}")
    end))
end

local function causative(verb, group, weak)
    if fc[verb] then 
        return fc[verb] 
    end
    if mw.ustring.len(group) == 4 then
        local a = mw.ustring.sub(verb, 1, 1)
        local b = mw.ustring.sub(verb, 2, 2)
        local c = mw.ustring.sub(verb, 3, 3)
        local d = mw.ustring.sub(verb, 4, 4)
        local x = "e"
        if d == "ḥ" or d == "ʕ" then
            x = "a"
        end
        if group == "CVVC" then
            a = mw.ustring.sub(verb, 1, 1)
            d = mw.ustring.sub(verb, -1) 
            b = gc[weak] 
            return a .. 'a' .. b .. b .. x .. d
            
        elseif group == "CCVV" then 
            return a .. 'a' .. b .. b .. c
            
        elseif group == "CVCC" then 
            return a .. 'a' .. c .. d .. x .. d
            
        else 
            return a .. 'a' .. b .. b .. x .. d
        end
    end
end

local function apply_pattern(verb, pattern, weakness)
    local v = verb
    local w = weakness or ""
    local a, b, c, d, e, y, z, x, rr, ss, sanse= "", "", "", "", "", "", "", '', '', '', ''
	local group = categorize(verb)
	local test=mw.ustring.sub(group,1,1)=='P'
	local test1,test2,test3,test4=false,false,false,false
	test3=(mw.ustring.sub(verb,1,3)=='sta' and categorize(mw.ustring.sub(verb,4))~='') --CCVC, CCVV
	if not test3 then test4=(mw.ustring.sub(verb,1,2)=='st' and categorize(mw.ustring.sub(verb,3))~='') end --CVCC, CVVC
	test2=(mw.ustring.sub(verb,1,2)=='te' and categorize(mw.ustring.sub(verb,3))~='') --CCVC, CCVV,
	if not test2 then test1=(mw.ustring.sub(verb,1,1)=='t' and categorize(mw.ustring.sub(verb,2))~='') end --CVCC, CVVC, ...
if test then
    if test1 or test3 then
        ss = "e" .. v
        local len = mw.ustring.len(verb)
        local last1 = mw.ustring.sub(verb, len, len)
        local last2 = mw.ustring.sub(verb, len - 1, len - 1)
        local last3 = mw.ustring.sub(verb, len - 2, len - 2)

        if C[last2] and C[last1] then
            rr = ss
        elseif C[last2] and V[last1] then
            local ss_len = mw.ustring.len(ss)
            rr = ss .. mw.ustring.sub(ss, ss_len, ss_len)
        elseif V[last2] and C[last1] then
            if C[last3] then
                local ss_len = mw.ustring.len(ss)
                rr = mw.ustring.sub(ss, 1, ss_len - 2) .. mw.ustring.sub(ss, ss_len, ss_len)
            else
                rr = ss
            end
        else
            rr = ss
        end
    elseif test2 then
        sanse='t' .. mw.ustring.sub(verb,3)    
        ss = "e" .. sanse
        local len = mw.ustring.len(verb)
        local last1 = mw.ustring.sub(verb, len, len)

        if V[last1] then
            local v_len = mw.ustring.len(v)
            local v_last1 = mw.ustring.sub(v, v_len, v_len)
            local v_last2 = mw.ustring.sub(v, v_len - 1, v_len - 1)
            rr = ss .. (C[v_last2] and v_last1 or "")
        else
            local sanse_len = mw.ustring.len(sanse)
            d = mw.ustring.sub(sanse, sanse_len, sanse_len)
            c = mw.ustring.sub(sanse, sanse_len - 1, sanse_len - 1)
            b = mw.ustring.sub(sanse, sanse_len - 2, sanse_len - 2)
            a = mw.ustring.sub(sanse, 1, sanse_len - 3)
			rr = "e" .. a .. c .. b .. d
        end
    elseif test4 then
        ss = "e" .. v
        local len = mw.ustring.len(verb)
        local last1 = mw.ustring.sub(verb, len, len)
        local last3 = mw.ustring.sub(verb, len - 2, len - 2)

        if V[last3] then
            rr = ss
        else
            if V[last1] then
                local ss_len = mw.ustring.len(ss)
                rr = ss .. mw.ustring.sub(ss, ss_len, ss_len)
            else
                local ss_len = mw.ustring.len(ss)
                rr = mw.ustring.sub(ss, 1, ss_len - 2) .. mw.ustring.sub(ss, ss_len, ss_len)
            end
        end
    end
	else
    local chars = split_chars(verb)
    local v_len = #chars
    if v_len == 4 then
        a, b, c, d = chars[1], chars[2], chars[3], chars[4]
    elseif group == 'V1' then
        b = chars[v_len]
        table.remove(chars, v_len)
        a = table.concat(chars)
    elseif group == 'V2' then
        c = chars[v_len]
        b = chars[v_len-1]
        table.remove(chars, v_len)
        table.remove(chars, v_len-1)
        a = table.concat(chars)
    else
        d = chars[v_len] or ""
        c = chars[v_len-1] or ""
        b = chars[v_len-2] or ""
        if v_len >= 3 then table.remove(chars, v_len) end
        if v_len >= 2 then table.remove(chars, v_len-1) end
        if v_len >= 1 then table.remove(chars, v_len-2) end
        a = table.concat(chars)
    end
	end
	x = (w == 'i' or w == 'e') and 'e' or 'a'
    if g[w] then
        y, z = g[w][1], g[w][2]
	end
	local chars = split_chars(verb)
    local v_len = #chars
    local first2_are_C = true
    for i = 1, math.min(2, v_len) do
        if not C[chars[i]] then first2_are_C = false break end
    end
    e = first2_are_C and 'e' or ''
    if x == "" then
        x = (e ~= "") and b or e
    end
    local k = first2_are_C and 'e' or ''
	local ep = (d=='ʕ' or d=='ḥ') and 'a' or 'e'
    local affix = {
        ['CCVV'] = { a .. b .. 'ii', v, a .. b .. 'ii', v, x .. a .. b .. w, x .. a .. b .. mw.ustring.rep(w, 2) },
        ['CCVC'] = { v, a .. c .. b .. d .. 'e', v, a .. c .. b .. d, w .. a .. b .. ep .. d, w .. a .. b .. d },
        ['CVCC'] = { v .. 'ii', v .. 'e', v .. 'ii', v, a .. w .. c .. d, a .. w .. c .. d },
        ['CVVC'] = { a .. y .. d, v .. 'e', a .. y .. d, v, a .. z .. d, a .. z .. d },
        ['V1']   = { a .. 'ii', v .. b, a .. 'ii', v .. b, e .. a .. 'i', e .. a .. 'ii' },
        ['V2']   = { v, a .. c .. 'e', v, a .. c, e .. v, e .. a .. c },
        ['V3']   = { a .. b .. d, v .. 'e', a .. b .. d, v, k .. v, k .. v }
    }
    local t, u, p_val, q, s, r = "", "", "", "", "", ""
    if affix[group] then
        t, u, p_val, q, s, r = unpack(affix[group])
    end
	if test1 then t,u,p_val,q,s,r=unpack(affix[categorize(mw.ustring.sub(verb,2))]) end
	if test2 or test4 then t,u,p_val,q,s,r=unpack(affix[categorize(mw.ustring.sub(verb,3))]) end
	if test3 then t,u,p_val,q,s,r=unpack(affix[categorize(mw.ustring.sub(verb,4))]) end
	if test then s,r=ss,rr end
	--t,u,p_val,q,s,r='tqol', 'tqaal', 'tqol', 'tqaal', 'etqaal', 'etqaal'
    local context = { p = p_val, q = q, r = r, s = s, t = t, u = u, v = v }
    return format_pattern(pattern, context)
end

local function h(verb, weak)
    local x, y, notverb
    local category = categorize(verb)
    if mw.ustring.sub(category,1,1) == 'P' then
        if mw.ustring.sub(verb, 1, 1) == "t" and C[mw.ustring.sub(verb, 2, 2)] then
            notverb = mw.ustring.sub(verb, 2)
            x = "t"
            y = "e"
        elseif mw.ustring.sub(verb, 1, 3) == "sta" then
            notverb = mw.ustring.sub(verb, 4)
            x = "st"
            y = "a"
        elseif mw.ustring.sub(verb, 1, 2) == "te" then
            x = "t"
            y = "e"
            notverb = mw.ustring.sub(verb, 3)
        else
            notverb = mw.ustring.sub(verb, 3)
            x = "st"
            y = "a"
        end
    end

    local PAST = Common[1]
    local NONPAST = Common[2]
    local IMPERATIVE = Common[3]

    local L = {}

    local past_list = {}
    if mw.ustring.sub(category,1,1)=='P' then
        for _, pattern in ipairs(PAST) do
            local applied = apply_pattern(notverb, pattern, weak)
            local first_char = mw.ustring.sub(applied, 1, 1)
            local second_char = mw.ustring.sub(applied, 2, 2)
            
            if C[first_char] and C[second_char] then
                table.insert(past_list, x .. y .. applied)
            else
                table.insert(past_list, x .. applied)
            end
        end
    else
        for _, pattern in ipairs(PAST) do
            table.insert(past_list, apply_pattern(verb, pattern, weak))
        end
    end
    table.insert(L, past_list)

    local nonpast_list = {}
    for _, pattern in ipairs(NONPAST) do
        table.insert(nonpast_list, apply_pattern(verb, pattern, weak))
    end
    table.insert(L, nonpast_list)

    local imp_list = {
        apply_pattern(verb, IMPERATIVE[1], weak),
        apply_pattern(verb, IMPERATIVE[2], weak)
    }
    table.insert(L, imp_list)

    return L
end

local function generate(verb, weak)
    if categorize(verb) == 'CCVC' then
        if mw.ustring.find(verb, 'o') then weak = 'o' end
        if mw.ustring.find(verb, 'e') then weak = 'e' end
    end
    
    if f_dict[verb] then
        return f_dict[verb]
    else
        return h(verb, weak)
    end
end

local function lattoar(answer, fa, inf)
	if answer == nil then return "—" end
    local x = tostring(answer)
    local chars = {}
    for i = 1, mw.ustring.len(x) do
        local j = mw.ustring.sub(x, i, i)
        chars[i] = conv[j] or j
    end
    x = table.concat(chars)
    local first_char = mw.ustring.sub(x, 1, 1)
    local is_vowel = false
    for _, val in pairs(v) do
        if first_char == val then
            is_vowel = true
            break
        end
    end
    if is_vowel then
        x = 'ا' .. x
    end
    for _, i in pairs(c) do
        x = mw.ustring.gsub(x, i .. i, i .. 'ّ')
	end
    for i, long_val in pairs(long) do
        x = mw.ustring.gsub(x, i, long_val)
	end
    local last_char = mw.ustring.sub(x, -1)
    if final[last_char] then
        x = mw.ustring.sub(x, 1, -2) .. final[last_char]
	end
	last_char = mw.ustring.sub(x,-1)
	if last_char == "ا" and (fa or fa~=nil) and inf then
    x = mw.ustring.sub(x, 1, -2) .. "ى"
	end
	if last_char == "ا" and tonumber(fa)==2 and inf == nil then
		x=mw.ustring.sub(x,1,-2) .. 'ة'
	end
	if last_char == 'و' then
		x=mw.ustring.sub(x,1,-2) .. 'وا'	
	end
    x = mw.ustring.gsub(x, 'اِا', 'آ')
	x = mw.ustring.gsub(x, 'اُو', 'او')
	x = mw.ustring.gsub(x, 'يُو', 'يو')
	if first_char == "​" then x = mw.ustring.gsub(x,'​','ا') end
    return x
end

local function lattolat(val)
	if val == nil then return "—" end
	val = mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(val, "ey", "ī"), "ow", "ū"), "ew", "ū"), "í", "eyy"), "ú", "oww")
	val = mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(mw.ustring.gsub(val,"ou","ū"),"aa","ā"), "ii", "ī"), "ee", "ē"), 'oo', 'ō')
	local short = {['ā'] = 'a', ['ē'] = 'e', ['ū'] = 'u', ['ī'] = 'i'}
	local last = mw.ustring.sub(val, -1)
	if last == 'e' then
		val = mw.ustring.sub(val, 1,-2) .. 'ə'
	end
	local ndtolast = mw.ustring.sub(val,-2,-2)
	if last == 'o' then
		local replc = short[ndtolast] and 'w' or 'u'
		val = mw.ustring.sub(val,1,-2) .. replc
	elseif short[last] then
		val=mw.ustring.sub(val,1,-2) .. short[last]
	end
return val
end

local function fill(X,am)
	local X_lat, X_ar, X_latar = {}, {}, {}
    for j, row in ipairs(X) do
		X_lat[j], X_ar[j] = {}, {}
        for i, val in ipairs(row) do
		local inf = (i==1 or i==2 or i==3 or i==4)
			X_ar[j][i] = lattoar(mw.ustring.gsub(mw.ustring.gsub(val,'aḥ','eḥ'),'eʕ','aʕ'), am, inf)
            X_lat[j][i] = lattolat(mw.ustring.gsub(mw.ustring.gsub(val,'eḥ','aḥ'),'eʕ','aʕ'))
		end
    end
table.insert(X_latar,X_lat)
table.insert(X_latar,X_ar)
return X_latar
end

local function set(verb)
	if verb == nil then return nil end
	-- f -> f^-1
	local value_to_key = {}
    for key, val in pairs(c) do
        value_to_key[val] = key
    end
    local newverb = ""
    local chars = split_chars(verb)
    for i = 1, #chars do
        local char = chars[i]
        newverb = newverb .. (value_to_key[char] or char)
	end
return newverb
end

function p.main(frame)
    local args = frame:getParent().args
    local verb = args[1] or "jee"
    local weak = args[2] or ""
	local px = args["px"] or nil
	--if px == nil then px = args[3] or nil end
	local cx = args["cx"] or nil
	--if cx == nil then cx = args[4] or nil end
	local am = args["am"] or nil
	--if am == nil then am = args[5] or nil end
	local vn = args["vn"] or nil
    local template_name = "aeb-conj/table"

	verb = set(verb)

	local chars = split_chars(verb)
    local v_len = #chars
	local first2_are_C = true
    for i = 1, math.min(2, v_len) do
        if not C[chars[i]] then first2_are_C = false break end
    end
	local group = categorize(verb)
	local L = generate(verb,weak)
	local L_lat, L_ar = unpack(fill(L,am))
	local M_lat, M_ar, N_lat, N_ar, O_lat, O_ar= {}, {}, {}, {}, {}, {}
	if px then
		local M = generate('t' .. (first2_are_C and 'e' or '') .. verb,weak)
		M_lat, M_ar = unpack(fill(M,am))
	end

	if cx then
		local N = generate(causative(verb, group, weak), weak)
		N_lat, N_ar = unpack(fill(N,am))
		chars = split_chars(causative(verb, group, weak))
		v_len = #chars
		first2_are_C = true
		for i = 1, math.min(2, v_len) do
		    if not C[chars[i]] then first2_are_C = false break end
		end
		local O = generate('t' .. (first2_are_C and 'e' or '') .. causative(verb,group,weak),weak)
		O_lat, O_ar = unpack(fill(O,am))
	end
	
	
    local t_args = {

		["verb"] = L_ar[1][3], ["group"] = categorize(verb),
        ["past-1st-s"]     = L_ar[1][1], ["past-1st-str"]    = L_lat[1][1],
        ["past-2nd-s"]    = L_ar[1][2], ["past-2nd-str"]   = L_lat[1][2],
        ["past-3rd-sm"]    = L_ar[1][3], ["past-3rd-smtr"]   = L_lat[1][3],
        ["past-3rd-sf"]    = L_ar[1][4], ["past-3rd-sftr"]   = L_lat[1][4],
        ["past-1st-p"]     = L_ar[1][5], ["past-1st-ptr"]    = L_lat[1][5],
        ["past-2nd-p"]     = L_ar[1][6], ["past-2nd-ptr"]    = L_lat[1][6],
        ["past-3rd-p"]     = L_ar[1][7], ["past-3rd-ptr"]    = L_lat[1][7],

        ["non-past-1st-s"]  = L_ar[2][1], ["non-past-1st-str"] = L_lat[2][1],
        ["non-past-2nd-s"] = L_ar[2][2], ["non-past-2nd-str"]= L_lat[2][2],
        ["non-past-3rd-sm"] = L_ar[2][3], ["non-past-3rd-smtr"]= L_lat[2][3],
        ["non-past-3rd-sf"] = L_ar[2][4], ["non-past-3rd-sftr"]= L_lat[2][4],
        ["non-past-1st-p"]  = L_ar[2][5], ["non-past-1st-ptr"] = L_lat[2][5],
        ["non-past-2nd-p"]  = L_ar[2][6], ["non-past-2nd-ptr"] = L_lat[2][6],
        ["non-past-3rd-p"]  = L_ar[2][7], ["non-past-3rd-ptr"] = L_lat[2][7],

        ["imperative-2nd-s"] = L_ar[3][1], ["imperative-2nd-str"] = L_lat[3][1],
        ["imperative-2nd-p"]  = L_ar[3][2], ["imperative-2nd-ptr"]  = L_lat[3][2],
		["vn"] = lattoar(set(vn),2), ["vntr"] = lattolat(set(vn))
	
}
if px then
for k,v in pairs({["passive-past-1st-s"] = M_ar[1][1], ["passive-past-1st-str"] = M_lat[1][1],
        ["passive-past-2nd-s"] = M_ar[1][2], ["passive-past-2nd-str"] = M_lat[1][2],
        ["passive-past-3rd-sm"] = M_ar[1][3], ["passive-past-3rd-smtr"] = M_lat[1][3],
        ["passive-past-3rd-sf"] = M_ar[1][4], ["passive-past-3rd-sftr"] = M_lat[1][4],
        ["passive-past-1st-p"] = M_ar[1][5], ["passive-past-1st-ptr"] = M_lat[1][5],
        ["passive-past-2nd-p"] = M_ar[1][6], ["passive-past-2nd-ptr"] = M_lat[1][6],
        ["passive-past-3rd-p"] = M_ar[1][7], ["passive-past-3rd-ptr"] = M_lat[1][7],

        ["passive-non-past-1st-s"]  = M_ar[2][1], ["passive-non-past-1st-str"] = M_lat[2][1],
        ["passive-non-past-2nd-s"] = M_ar[2][2], ["passive-non-past-2nd-str"]= M_lat[2][2],
        ["passive-non-past-3rd-sm"] = M_ar[2][3], ["passive-non-past-3rd-smtr"]= M_lat[2][3],
        ["passive-non-past-3rd-sf"] = M_ar[2][4], ["passive-non-past-3rd-sftr"]= M_lat[2][4],
        ["passive-non-past-1st-p"] = M_ar[2][5], ["passive-non-past-1st-ptr"] = M_lat[2][5],
        ["passive-non-past-2nd-p"] = M_ar[2][6], ["passive-non-past-2nd-ptr"] = M_lat[2][6],
        ["passive-non-past-3rd-p"] = M_ar[2][7], ["passive-non-past-3rd-ptr"] = M_lat[2][7],

        ["passive-imperative-2nd-s"] = M_ar[3][1], ["passive-imperative-2nd-str"] = M_lat[3][1],
		["passive-imperative-2nd-p"] = M_ar[3][2], ["passive-imperative-2nd-ptr"] = M_lat[3][2]}) do
t_args[k]=v
end
end

if cx then		
for k,v in pairs({["causative-past-1st-s"] = N_ar[1][1], ["causative-past-1st-str"] = N_lat[1][1],
        ["causative-past-2nd-s"] = N_ar[1][2], ["causative-past-2nd-str"]   = N_lat[1][2],
        ["causative-past-3rd-sm"] = N_ar[1][3], ["causative-past-3rd-smtr"]   = N_lat[1][3],
        ["causative-past-3rd-sf"] = N_ar[1][4], ["causative-past-3rd-sftr"]   = N_lat[1][4],
        ["causative-past-1st-p"] = N_ar[1][5], ["causative-past-1st-ptr"]    = N_lat[1][5],
        ["causative-past-2nd-p"] = N_ar[1][6], ["causative-past-2nd-ptr"]    = N_lat[1][6],
        ["causative-past-3rd-p"] = N_ar[1][7], ["causative-past-3rd-ptr"]    = N_lat[1][7],

        ["causative-non-past-1st-s"] = N_ar[2][1], ["causative-non-past-1st-str"] = N_lat[2][1],
        ["causative-non-past-2nd-s"] = N_ar[2][2], ["causative-non-past-2nd-str"]= N_lat[2][2],
        ["causative-non-past-3rd-sm"] = N_ar[2][3], ["causative-non-past-3rd-smtr"]= N_lat[2][3],
        ["causative-non-past-3rd-sf"] = N_ar[2][4], ["causative-non-past-3rd-sftr"]= N_lat[2][4],
        ["causative-non-past-1st-p"] = N_ar[2][5], ["causative-non-past-1st-ptr"] = N_lat[2][5],
        ["causative-non-past-2nd-p"] = N_ar[2][6], ["causative-non-past-2nd-ptr"] = N_lat[2][6],
        ["causative-non-past-3rd-p"] = N_ar[2][7], ["causative-non-past-3rd-ptr"] = N_lat[2][7],

        ["causative-imperative-2nd-s"] = N_ar[3][1], ["causative-imperative-2nd-str"] = N_lat[3][1],
        ["causative-imperative-2nd-p"] = N_ar[3][2], ["causative-imperative-2nd-ptr"]  = N_lat[3][2]
    }) do
t_args[k]=v
end
for k,v in pairs({["pcausative-past-1st-s"] = O_ar[1][1], ["pcausative-past-1st-str"] = O_lat[1][1],
        ["pcausative-past-2nd-s"] = O_ar[1][2], ["pcausative-past-2nd-str"]   = O_lat[1][2],
        ["pcausative-past-3rd-sm"] = O_ar[1][3], ["pcausative-past-3rd-smtr"]   = O_lat[1][3],
        ["pcausative-past-3rd-sf"] = O_ar[1][4], ["pcausative-past-3rd-sftr"]   = O_lat[1][4],
        ["pcausative-past-1st-p"] = O_ar[1][5], ["pcausative-past-1st-ptr"]    = O_lat[1][5],
        ["pcausative-past-2nd-p"] = O_ar[1][6], ["pcausative-past-2nd-ptr"]    = O_lat[1][6],
        ["pcausative-past-3rd-p"] = O_ar[1][7], ["pcausative-past-3rd-ptr"]    = O_lat[1][7],

        ["pcausative-non-past-1st-s"] = O_ar[2][1], ["pcausative-non-past-1st-str"] = O_lat[2][1],
        ["pcausative-non-past-2nd-s"] = O_ar[2][2], ["pcausative-non-past-2nd-str"]= O_lat[2][2],
        ["pcausative-non-past-3rd-sm"] = O_ar[2][3], ["pcausative-non-past-3rd-smtr"]= O_lat[2][3],
        ["pcausative-non-past-3rd-sf"] = O_ar[2][4], ["pcausative-non-past-3rd-sftr"]= O_lat[2][4],
        ["pcausative-non-past-1st-p"] = O_ar[2][5], ["pcausative-non-past-1st-ptr"] = O_lat[2][5],
        ["pcausative-non-past-2nd-p"] = O_ar[2][6], ["pcausative-non-past-2nd-ptr"] = O_lat[2][6],
        ["pcausative-non-past-3rd-p"] = O_ar[2][7], ["pcausative-non-past-3rd-ptr"] = O_lat[2][7],

        ["pcausative-imperative-2nd-s"] = O_ar[3][1], ["pcausative-imperative-2nd-str"] = O_lat[3][1],
        ["pcausative-imperative-2nd-p"] = O_ar[3][2], ["pcausative-imperative-2nd-ptr"]  = O_lat[3][2]
    }) do
t_args[k]=v
end
end
return frame:expandTemplate{ title = template_name, args = t_args }
end

return p
