package ui.login
{
   import cfg.Global;
   import common.MaskWord;
   import control.ui.UILoginControl;
   import event.LocalEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import module.ModuleWithProgressBar;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.login.base.RoleNameRenderer;
   import uiComponent.button.F_button;
   import uiComponent.group.F_dropDownPanel;
   import uiComponent.text.F_limitLengthInput;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   import wx.utils.StringUtil;
   
   public final class WindowCreateRole extends ModuleWithProgressBar
   {
      
      private var m_mainView:MovieClip;
      
      private var m_input:F_limitLengthInput;
      
      private var m_okButton:F_button;
      
      private var m_randNameBtn:F_button;
      
      private var m_sexMale:F_button;
      
      private var m_sexFemale:F_button;
      
      private var m_maleAvatar:MovieClip;
      
      private var m_femaleAvatar:MovieClip;
      
      private var m_selSex:int;
      
      private var m_tips:DisplayObject;
      
      private var m_text:TextField;
      
      private var m_randNameGen:RandomName;
      
      private var m_bMale:Boolean;
      
      private var m_mask_word:MaskWord;
      
      private var m_errorPanel:F_dropDownPanel;
      
      private var m_isRandName:Boolean = true;
      
      private var m_baseName:String;
      
      public function WindowCreateRole()
      {
         super();
         m_randNameGen = new RandomName();
         m_mask_word = new MaskWord();
         mouseEnabled = false;
         tabEnabled = false;
         tabChildren = false;
         m_bMale = true;
         mouseEnabled = true;
         addEventListener("click",onMouseClick);
         addEventListener("keyDown",onKeyDownHandler);
         loadSwf("CreateRole_Res");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         init();
      }
      
      override public function init() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_CreateRole_Panel") as MovieClip;
         addChild(m_mainView);
         m_input = new F_limitLengthInput(m_mainView["fla_mcButtonBar"]["fla_textNameInput"]);
         m_input.limitLength = 6;
         m_input.addEventListener("change",stopRandName);
         m_tips = m_mainView["fla_mcButtonBar"]["fla_mcInputTip"];
         m_text = m_mainView["fla_mcButtonBar"]["fla_mcInputTip"]["fla_textTip"];
         setTips();
         m_randNameBtn = new F_button(m_mainView["fla_mcButtonBar"]["fla_btnRandName"]);
         m_sexFemale = new F_button(m_mainView["fla_btnFemale"]);
         m_sexMale = new F_button(m_mainView["fla_btnMale"]);
         m_okButton = new F_button(m_mainView["fla_mcButtonBar"]["fla_btnStartGame"]);
         m_maleAvatar = m_mainView["fla_mcMale"];
         m_femaleAvatar = m_mainView["fla_mcFemale"];
         m_errorPanel = new F_dropDownPanel(m_mainView["fla_mcButtonBar"]["fla_mcMoreName"]);
         m_errorPanel.addEventListener("itemClick",onUserNameClick);
         m_errorPanel.itemRenderer = new RoleNameRenderer();
         m_errorPanel.visible = false;
         m_maleAvatar.gotoAndStop(1);
         m_femaleAvatar.gotoAndStop(1);
         m_maleAvatar.visible = false;
         m_femaleAvatar.visible = false;
         m_randNameBtn.addEventListener("click",onButtonClickHandler);
         m_sexMale.addEventListener("click",onButtonClickHandler);
         m_sexFemale.addEventListener("click",onButtonClickHandler);
         m_okButton.addEventListener("click",onButtonClickHandler);
         m_sexFemale.selected = true;
         m_femaleAvatar.gotoAndPlay(1);
         m_femaleAvatar.visible = true;
         m_selSex = 0;
         resetInput();
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_okButton:
               handler();
               break;
            case m_sexMale:
               if(m_selSex != 1)
               {
                  m_selSex = 1;
                  m_sexMale.selected = true;
                  m_sexFemale.selected = false;
                  m_maleAvatar.gotoAndPlay(1);
                  m_maleAvatar.visible = true;
                  m_femaleAvatar.gotoAndStop(1);
                  m_femaleAvatar.visible = false;
                  if(m_isRandName)
                  {
                     this.genName();
                     this.setTips();
                  }
               }
               break;
            case m_sexFemale:
               if(m_selSex != 0)
               {
                  m_selSex = 0;
                  m_sexMale.selected = false;
                  m_sexFemale.selected = true;
                  m_femaleAvatar.gotoAndPlay(1);
                  m_femaleAvatar.visible = true;
                  m_maleAvatar.gotoAndStop(1);
                  m_maleAvatar.visible = false;
                  if(m_isRandName)
                  {
                     this.genName();
                     this.setTips();
                  }
               }
               break;
            case m_randNameBtn:
               genName();
         }
      }
      
      private function stopRandName(param1:Event) : void
      {
         m_isRandName = false;
         this.m_baseName = this.m_input.text;
      }
      
      private function handler() : void
      {
         var onOKBtnClick:Function = function():void
         {
            trace("++++++++++++++++++++");
            onOKBtnClickHandle();
         };
         var failCallback:Function = function():void
         {
         };
         RickSociatyNameRequest.checkName(m_input.textField.text,onOKBtnClick,failCallback,true,true);
      }
      
      private function onOKBtnClickHandle() : void
      {
         var _loc6_:String = null;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         if(m_input.validateEmpty())
         {
            this.setTips();
            return;
         }
         if(m_input.validateWhiteSpace())
         {
            this.setTips("昵称不能包含空格~");
            return;
         }
         if(null != m_mask_word)
         {
            _loc6_ = m_mask_word.ReplaceUserName(m_input.textField.text);
            if("0" != _loc6_)
            {
               if("2" == _loc6_)
               {
                  this.setTips("该昵称已被使用~");
                  return;
               }
               selectMaskWord(_loc6_,m_input.textField.text);
               this.setTips("昵称不能包含敏感词~");
               return;
            }
         }
         var _loc1_:int = 0;
         var _loc2_:String = m_input.textField.text;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc7_ = _loc2_.charAt(_loc3_);
            if(StringUtil.isChinese(_loc7_))
            {
               _loc1_ += 2;
            }
            else if(StringUtil.isNumber(_loc7_))
            {
               _loc1_ += 1;
            }
            else if(StringUtil.isEnglish(_loc7_))
            {
               _loc1_ += 1;
            }
            else
            {
               if(_loc7_ != "_")
               {
                  this.setTips("不能输入非法字符~");
                  return;
               }
               _loc1_ += 1;
            }
            _loc3_++;
         }
         if(_loc1_ < 3)
         {
            this.setTips("昵称长度小于3个字符~");
            return;
         }
         if(_loc1_ > 20)
         {
            this.setTips("昵称长度大于20个字符~");
            return;
         }
         var _loc4_:RegExp = /^[一-龥A-Za-z0-9_]+$/;
         var _loc5_:Array = _loc2_.match(_loc4_);
         if(_loc5_ == null)
         {
            this.setTips("不能输入非法字符~");
            return;
         }
         if(m_selSex == -1)
         {
            this.setTips("没有选择性别");
            return;
         }
         lock(true);
         UILoginControl.getInstance().dispatchEvent(new Event("complete"));
         Global.g_LocalEvents.addEventListener("GAMETEXT_EVENT",errorHandler);
      }
      
      private function selectMaskWord(param1:String, param2:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            if(param1.charAt(_loc5_) == param2.charAt(_loc4_) && _loc3_ == 0)
            {
               _loc4_++;
            }
            else
            {
               while(param1.charAt(_loc5_) == "*")
               {
                  if(++_loc5_ >= param1.length)
                  {
                     break;
                  }
               }
               if(_loc5_ >= param1.length)
               {
                  _loc3_ = param2.length;
                  m_input.setSelection(_loc4_,_loc3_);
                  return;
               }
               _loc3_ = _loc4_;
               while(_loc3_ < param2.length)
               {
                  if(param2.charAt(_loc3_) == param1.charAt(_loc5_))
                  {
                     m_input.setSelection(_loc4_,_loc3_);
                     return;
                  }
                  _loc3_++;
               }
            }
            _loc5_++;
         }
      }
      
      private function onKeyDownHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            handler();
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target == this.m_input.textField)
         {
            this.setTips("");
         }
         else if(this.m_input.textField.length == 0)
         {
            this.setTips();
         }
      }
      
      private function errorHandler(param1:LocalEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:* = param1.Parameter;
         if(2 === _loc4_)
         {
            _loc2_ = this.m_baseName;
            _loc3_ = this.m_randNameGen.getRandomNameArr(_loc2_,this.m_selSex);
            if(this.m_isRandName)
            {
               this.m_input.text = _loc3_.shift();
            }
            showErrorPanel(_loc3_);
            this.lock(false);
         }
         Global.g_LocalEvents.removeEventListener("GAMETEXT_EVENT",errorHandler);
      }
      
      private function onUserNameClick(param1:ItemClickEvent) : void
      {
         if(param1)
         {
            m_input.text = param1.label;
            m_isRandName = false;
         }
      }
      
      private function showErrorPanel(param1:Array) : void
      {
         m_errorPanel.dataProvider = new ArrayCollection(param1);
         m_errorPanel.visible = true;
      }
      
      public function resetInput() : void
      {
         m_input.text = "";
         if(stage)
         {
            stage.focus = m_input.textField;
            m_input.setSelection(0,0);
            this.genName();
         }
      }
      
      private function setTips(param1:String = "为自己取一个名字吧~") : void
      {
         if(param1 == "")
         {
            this.m_tips.visible = false;
         }
         else
         {
            this.m_text.text = param1;
            this.m_tips.visible = true;
         }
      }
      
      private function genName() : void
      {
         var _loc1_:Array = null;
         if(this.m_selSex == 1)
         {
            m_baseName = m_randNameGen.genMaleName();
            _loc1_ = this.m_randNameGen.getRandomNameArr(m_baseName,this.m_selSex);
            m_input.text = _loc1_[int(_loc1_.length * Math.random())];
         }
         else
         {
            m_baseName = m_randNameGen.genFemaleName();
            _loc1_ = this.m_randNameGen.getRandomNameArr(m_baseName,this.m_selSex);
            m_input.text = _loc1_[int(_loc1_.length * Math.random())];
         }
         m_isRandName = true;
      }
      
      public function setSex(param1:int) : void
      {
         this.m_selSex = param1;
         this.m_sexMale.selected = this.m_selSex == 1;
         this.m_sexFemale.selected = this.m_selSex != 1;
         genName();
      }
      
      public function getCreateName() : String
      {
         return StringUtil.trim(m_input.text);
      }
      
      public function getSex() : int
      {
         return m_selSex;
      }
      
      public function lock(param1:Boolean) : void
      {
         mouseChildren = !param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_okButton.removeEventListener("click",onButtonClickHandler);
         m_okButton = null;
         m_input = null;
      }
   }
}

