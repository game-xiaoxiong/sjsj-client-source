package func.chuochuowo.changeAbility
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.goods.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.SoulSkillSlotView;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class ChangeAbilityPanel extends F_window
   {
      
      private static const ITEM_ID:Array = [];
      
      public var m_range:int;
      
      public var m_saveLevel:int;
      
      public var m_saveSoulSlotData:SoulSlotData;
      
      public var m_saveExtendAbility:int;
      
      public var m_rareNum:int;
      
      private var m_abilityValue:int;
      
      public var abilityArr:Array = [];
      
      private var m_mcRareGridVec:Vector.<SoulAbilityIcon>;
      
      private var m_mcShining2:MovieClip;
      
      private var m_mcShining1:MovieClip;
      
      private var _m_textSoulName:F_label;
      
      private var m_btnChangeAbility:F_button;
      
      private var _m_textCurrentAbilityName:F_label;
      
      private var _m_textNextAbility:F_label;
      
      private var m_mcSoulView:SoulSkillSlotView;
      
      private var m_mcRareGridSelected:SoulAbilityIcon;
      
      private var _m_selectedSlot:int;
      
      private var _m_selectedRareAbility:int = -1;
      
      private var m_rarePoint:Array = [[[214,183],[287,157],[360,183]],[[195,234],[240,171],[335,171],[383,234]],[[183,260],[214,183],[287,157],[360,183],[388,260]],[[193,280],[195,234],[240,171],[335,171],[383,234],[373,280]]];
      
      public function ChangeAbilityPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function set Range(param1:int) : void
      {
         m_range = param1;
      }
      
      public function get Range() : int
      {
         return m_range;
      }
      
      public function set abilityValue(param1:*) : void
      {
         m_abilityValue = param1;
      }
      
      public function get abilityValue() : int
      {
         return m_abilityValue;
      }
      
      public function get m_textSoulName() : F_label
      {
         return _m_textSoulName;
      }
      
      public function set m_textSoulName(param1:F_label) : void
      {
         _m_textSoulName = param1;
      }
      
      public function get m_textCurrentAbilityName() : F_label
      {
         return _m_textCurrentAbilityName;
      }
      
      public function set m_textCurrentAbilityName(param1:F_label) : void
      {
         _m_textCurrentAbilityName = param1;
      }
      
      public function get m_textNextAbility() : F_label
      {
         return _m_textNextAbility;
      }
      
      public function set m_textNextAbility(param1:F_label) : void
      {
         _m_textNextAbility = param1;
      }
      
      public function get m_selectedSlot() : int
      {
         return _m_selectedSlot;
      }
      
      public function set m_selectedSlot(param1:int) : void
      {
         _m_selectedSlot = param1;
      }
      
      public function get m_selectedRareAbility() : int
      {
         return _m_selectedRareAbility;
      }
      
      public function set m_selectedRareAbility(param1:int) : void
      {
         _m_selectedRareAbility = param1;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["RareSoulAbility"];
      }
      
      override public function show() : void
      {
         super.show();
         this.m_selectedSlot = GameData.me.slotID;
         if(!m_loadCompleted)
         {
            return;
         }
         this.update();
         playAllMovieClips();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChangeAbility_Mc") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      public function setSelectedSlot(param1:int) : void
      {
         selectSoulSlot(param1);
      }
      
      public function selectSoulSlot(param1:int) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         this.m_selectedSlot = param1;
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(m_selectedSlot);
         if(!_loc6_)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < m_mcRareGridVec.length)
         {
            m_mcRareGridVec[_loc4_].visible = false;
            if(this.abilityValue > 0)
            {
               m_mcRareGridVec[1].x = 287;
               m_mcRareGridVec[1].y = 157;
               m_mcRareGridVec[1].visible = true;
               m_mcRareGridVec[1].selected = true;
               m_mcRareGridVec[1].currentSlotID = this.m_selectedSlot;
               m_mcRareGridVec[1].elementIndex = abilityValue;
            }
            else if(abilityArr.length > 0)
            {
               if(abilityArr[_loc4_])
               {
                  if(m_rareNum >= 3)
                  {
                     _loc5_ = m_rarePoint[m_rareNum - 3];
                     m_mcRareGridVec[_loc4_].x = _loc5_[_loc4_][0];
                     m_mcRareGridVec[_loc4_].y = _loc5_[_loc4_][1];
                     m_mcRareGridVec[_loc4_].visible = true;
                     m_mcRareGridVec[_loc4_].selected = false;
                     m_mcRareGridVec[_loc4_].currentSlotID = this.m_selectedSlot;
                     m_mcRareGridVec[_loc4_].elementIndex = abilityArr[_loc4_];
                  }
                  else
                  {
                     _loc5_ = m_rarePoint[0];
                     m_mcRareGridVec[_loc4_].x = _loc5_[_loc4_ + 1][0];
                     m_mcRareGridVec[_loc4_].y = _loc5_[_loc4_ + 1][1];
                     m_mcRareGridVec[_loc4_].visible = true;
                     m_mcRareGridVec[_loc4_].selected = false;
                     m_mcRareGridVec[_loc4_].currentSlotID = this.m_selectedSlot;
                     m_mcRareGridVec[_loc4_].elementIndex = abilityArr[_loc4_];
                  }
               }
            }
            else
            {
               if(m_rareNum > 1)
               {
                  _loc5_ = m_rarePoint[m_rareNum - 3];
               }
               if(m_rareNum > 0 && _loc5_[_loc4_])
               {
                  if(m_rareNum > _loc4_)
                  {
                     m_mcRareGridVec[_loc4_].x = _loc5_[_loc4_][0];
                     m_mcRareGridVec[_loc4_].y = _loc5_[_loc4_][1];
                     m_mcRareGridVec[_loc4_].visible = true;
                     m_mcRareGridVec[_loc4_].selected = false;
                     m_mcRareGridVec[_loc4_].currentSlotID = this.m_selectedSlot;
                     m_mcRareGridVec[_loc4_].elementIndex = this.Range + _loc4_;
                  }
               }
               else
               {
                  m_mcRareGridVec[_loc4_].visible = false;
                  m_mcRareGridVec[_loc4_].selected = false;
                  m_mcRareGridVec[_loc4_].currentSlotID = this.m_selectedSlot;
                  m_mcRareGridVec[_loc4_].elementIndex = _loc4_ + 1;
               }
               if(!m_rareNum)
               {
                  m_mcRareGridVec[_loc4_].visible = true;
                  m_mcRareGridVec[_loc4_].selected = true;
               }
            }
            _loc4_++;
         }
         m_selectedRareAbility = -1;
         m_mcRareGridSelected.currentSlotID = this.m_selectedSlot;
         this.m_textSoulName.text = _loc6_.ball.name;
         var _loc2_:int = int(_loc6_.ball.getExtendAbilityIndex());
         var _loc3_:int = int(_loc6_.ball.getExtendAbilityLevel());
         this.m_mcShining2.visible = false;
         this.m_mcShining2.gotoAndStop(1);
         if(_loc3_ > 0)
         {
            m_mcRareGridSelected.elementIndex = _loc2_;
            this.m_textCurrentAbilityName.text = SoulAbilityExtend.getInstance().getDataByIndex(_loc2_).abilityName + "Lv" + _loc3_;
            this.m_textNextAbility.text = "未选择";
         }
         else
         {
            m_mcRareGridSelected.elementIndex = 0;
            this.m_textCurrentAbilityName.text = "尚未魂力解放";
            this.m_textNextAbility.text = "无";
         }
         m_mcSoulView.update(this.m_selectedSlot);
      }
      
      public function selectRareAbility(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_selectedRareAbility = param1;
         _loc3_ = 0;
         while(_loc3_ < m_mcRareGridVec.length)
         {
            if(_loc3_ == param1)
            {
               m_mcRareGridVec[_loc3_].selected = true;
            }
            else
            {
               m_mcRareGridVec[_loc3_].selected = false;
            }
            _loc3_++;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(m_selectedSlot);
         if(_loc4_)
         {
            this.m_textSoulName.text = _loc4_.ball.name;
            _loc2_ = int(_loc4_.ball.getExtendAbilityLevel());
            if(_loc2_ > 0)
            {
               if(param1 >= 0)
               {
                  this.m_mcShining2.visible = true;
                  this.m_mcShining2.gotoAndPlay(1);
                  if(this.abilityValue > 0)
                  {
                     this.m_textNextAbility.text = SoulAbilityExtend.getInstance().getDataByIndex(abilityValue).abilityName + " Lv" + _loc2_;
                     m_mcRareGridSelected.elementIndex = this.abilityValue;
                  }
                  else if(abilityArr.length > 0)
                  {
                     this.m_textNextAbility.text = SoulAbilityExtend.getInstance().getDataByIndex(abilityArr[param1]).abilityName + " Lv" + _loc2_;
                     m_mcRareGridSelected.elementIndex = abilityArr[param1];
                  }
                  else if(m_rareNum > 0)
                  {
                     this.m_textNextAbility.text = SoulAbilityExtend.getInstance().getDataByIndex(this.Range + param1).abilityName + " Lv" + _loc2_;
                     m_mcRareGridSelected.elementIndex = this.Range + param1;
                  }
                  else
                  {
                     this.m_textNextAbility.text = SoulAbilityExtend.getInstance().getDataByIndex(1 + param1).abilityName + " Lv" + _loc2_;
                     m_mcRareGridSelected.elementIndex = 1 + param1;
                  }
               }
               else
               {
                  this.m_textNextAbility.text = "无";
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("请选择一个已魂解的武魂");
               this.m_textNextAbility.text = "无";
            }
         }
         else
         {
            this.m_textSoulName.text = "";
            this.m_textCurrentAbilityName.text = "无";
            this.m_textNextAbility.text = "无";
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcRareGridVec = new Vector.<SoulAbilityIcon>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_mcRareGridVec.push(new SoulAbilityIcon(m_mainView["fla_mcRareGrid" + (_loc1_ + 1)] as MovieClip,_loc1_));
            m_mcRareGridVec[_loc1_].addEventListener("mouseDown",onSelectOneGrid);
            if(m_rareNum > 0)
            {
               if(m_rareNum > _loc1_)
               {
                  m_mcRareGridVec[_loc1_].elementIndex = this.Range + _loc1_;
               }
            }
            else
            {
               m_mcRareGridVec[_loc1_].elementIndex = _loc1_ + 1;
            }
            _loc1_++;
         }
         m_mcShining2 = m_mainView["fla_mcShining2"] as MovieClip;
         m_mcShining2.stop();
         m_mcShining2.visible = false;
         m_mcShining1 = m_mainView["fla_mcShining1"] as MovieClip;
         m_mcShining1.stop();
         m_mcShining1.visible = false;
         m_textSoulName = new F_label(m_mainView["fla_textSoulName"] as TextField);
         m_btnChangeAbility = new F_button(m_mainView["fla_btnChangeAbility"] as SimpleButton);
         m_textCurrentAbilityName = new F_label(m_mainView["fla_textCurrentAbilityName"] as TextField);
         m_textNextAbility = new F_label(m_mainView["fla_textNextAbility"] as TextField);
         m_mcSoulView = new SoulSkillSlotView(m_mainView["fla_mcSoulView"] as MovieClip,setSelectedSlot);
         m_mcRareGridSelected = new SoulAbilityIcon(m_mainView["fla_mcRareGridSelected"]);
         m_mcRareGridSelected.buttonEnabled = false;
         m_btnChangeAbility.addEventListener("click",onOkBtnClick);
         this.update();
         pushMovingObject(this.m_mainView);
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         m_saveSoulSlotData = SoulModel.getInstance().getSoul(m_selectedSlot);
         m_saveExtendAbility = m_selectedRareAbility + this.Range;
         if(this.abilityValue > 0)
         {
            m_saveExtendAbility = this.abilityValue;
         }
         else if(abilityArr.length > 0)
         {
            m_saveExtendAbility = abilityArr[m_selectedRareAbility];
         }
         if(m_selectedRareAbility < 0)
         {
            _loc5_ = "请点选一个稀有魂解";
            PromptControl.getInstance().autoDestroyText(_loc5_);
            return;
         }
         var _loc2_:int = int(m_saveSoulSlotData.ball.getExtendAbilityIndex());
         var _loc3_:int = int(m_saveSoulSlotData.ball.getExtendAbilityLevel());
         if(_loc3_ <= 0)
         {
            _loc5_ = "当前武魂还未进行魂解，请重新选择其他武魂。";
            PromptControl.getInstance().autoDestroyText(_loc5_);
            return;
         }
         if(_loc2_ == m_saveExtendAbility)
         {
            _loc5_ = "当前魂解没有变化，请重新选择";
            PromptControl.getInstance().autoDestroyText(_loc5_);
            return;
         }
         if(m_saveSoulSlotData && m_saveSoulSlotData.ball)
         {
            _loc5_ = "是否把 " + m_saveSoulSlotData.ball.name + "\n【" + m_textCurrentAbilityName.text + "】替换为【" + m_textNextAbility.text + "】？";
            _loc4_ = new PromptMsgCanCallBack(_loc5_,"提示",2,confirmClickOK);
            if(m_saveSoulSlotData.ball.abilityBrokenLvl == 0)
            {
               _loc4_.tipContent = "注意：替换魂解将会把当前已有的魂力经验清零(等级不变)";
            }
            else if(m_saveSoulSlotData.ball.abilityBrokenLvl >= 10)
            {
               _loc4_.tipContent = "注意：替换魂解后魂力经验和等级不变(魂力突破等级不变)";
            }
            else
            {
               _loc4_.tipContent = "注意：替换魂解后魂力等级将进行重新计算(魂力突破等级不变)";
            }
            _loc4_.yesLabel = "确定";
            _loc4_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
      }
      
      override public function windowClose() : void
      {
         var _loc2_:String = null;
         _loc2_ = "你确定要退出吗？本次没有进行稀有魂解替换。";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"提示",2,closeClickOK);
         _loc1_.yesLabel = "确定";
         _loc1_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function closeClickOK() : void
      {
         super.windowClose();
      }
      
      private function confirmClickOK() : void
      {
         if(ChangeAbilityModule.getInstance().m_page == 1)
         {
            if(ChangeAbilityModule.getInstance().item)
            {
               if(this.abilityValue > 0)
               {
                  Send.useSoulChoose(ChangeAbilityModule.getInstance().item.index,m_selectedSlot,this.abilityValue);
               }
               else if(abilityArr.length > 0)
               {
                  Send.useSoulChoose(ChangeAbilityModule.getInstance().item.index,m_selectedSlot,abilityArr[m_selectedRareAbility]);
               }
               else if(m_rareNum > 0)
               {
                  Send.useSoulChoose(ChangeAbilityModule.getInstance().item.index,m_selectedSlot,m_selectedRareAbility + this.Range);
               }
               else
               {
                  Send.useSoulChoose(ChangeAbilityModule.getInstance().item.index,m_selectedSlot,m_selectedRareAbility + 1);
               }
            }
         }
         else
         {
            ChangeAbilityModule.getInstance().clickFunc(m_selectedSlot,m_selectedRareAbility + this.Range);
         }
      }
      
      private function onSelectOneGrid(param1:MouseEvent) : void
      {
         var _loc2_:int = (param1.target as SoulAbilityIcon).index;
         m_selectedRareAbility = _loc2_;
         selectRareAbility(_loc2_);
      }
      
      public function update() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         m_mcSoulView.update(this.m_selectedSlot);
         m_selectedSlot = GameData.me.slotID;
         selectSoulSlot(m_selectedSlot);
      }
      
      override public function hide() : void
      {
         ChangeAbilityModule.getInstance().m_page = 0;
         ChangeAbilityModule.getInstance().item = null;
         super.hide();
      }
      
      public function promptText() : void
      {
         PromptControl.getInstance().autoDestroyText(m_saveSoulSlotData.ball.name + " 替换魂解成功,快去展示一下新魂解吧！");
      }
   }
}

