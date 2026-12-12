package newFunc.animalCamp
{
   import control.SoulChoice.SoulChoiceGrid;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.beast.BeastXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class AnimalCampBelongSoulPanel extends CommonWindow
   {
      
      private var m_txtSoulName:F_label;
      
      private var m_txtBeastName:F_label;
      
      private var m_btnBelongSoul:F_button;
      
      public var m_specId:int;
      
      public var m_itemId:int;
      
      private var m_slotList:Vector.<SoulChoiceGrid>;
      
      private var m_curSlot:SoulChoiceGrid;
      
      private var txtList:Array;
      
      private var m_monsterAnimation:Monster4StoryAnimation;
      
      private var Str:String;
      
      private var m_mcCheckList:Vector.<MovieClip>;
      
      private var m_mcCheckTageList:Vector.<MovieClip>;
      
      private var _slot:SoulChoiceGrid;
      
      private var selectSlotId:int;
      
      private var _slotMovie:MovieClip;
      
      private var m_curSlotMovie:MovieClip;
      
      private var m_index:int;
      
      private var checkNum:int;
      
      public function AnimalCampBelongSoulPanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AnimalCamp";
         mainViewClass = "AnimalCamp_Belong_Soul";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:SoulChoiceGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_txtSoulName = new F_label(m_mainView["fla_mcSoulName"]["fla_txtSoulName"]);
         m_txtBeastName = new F_label(m_mainView["fla_mcBeastName"]["fla_txtBeastName"]);
         txtList = [];
         m_mcCheckList = new Vector.<MovieClip>();
         m_mcCheckTageList = new Vector.<MovieClip>();
         m_slotList = new Vector.<SoulChoiceGrid>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc2_ < 3)
            {
               m_mcCheckList.push(m_mainView["fla_mcCheck" + _loc2_]);
               m_mcCheckTageList.push(m_mainView["fla_mcCheck" + _loc2_]["fla_mcTage"]);
               m_mcCheckTageList[_loc2_].gotoAndStop(1);
            }
            txtList.push(new F_label(m_mainView["fla_txt" + _loc2_]));
            _loc1_ = new SoulChoiceGrid(m_mainView["fla_mcSoulSlot" + _loc2_]);
            _loc1_.m_slotId = _loc2_;
            _loc1_.addEventListener("click",onSlotClickHandler);
            m_slotList.push(_loc1_);
            _loc2_++;
         }
         m_btnBelongSoul = new F_button(m_mainView["fla_btnBelongSoul"]);
         m_btnBelongSoul.addEventListener("click",onBelongSoul);
         var _loc3_:MovieClip = m_mainView["fla_mcContainer"];
         m_monsterAnimation = new Monster4StoryAnimation();
         _loc3_.addChild(m_monsterAnimation);
         update(m_specId,m_itemId);
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         if(param1)
         {
            _slot = param1.currentTarget as SoulChoiceGrid;
         }
         else
         {
            _slot = m_slotList[0] as SoulChoiceGrid;
         }
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = _slot;
         m_curSlot.selected = true;
         selectSlotId = m_curSlot.getData().slotId;
         m_txtSoulName.text = m_curSlot.getData().ball.name;
         Str = m_curSlot.getData().ball.name;
         updateCheck();
      }
      
      private function onBelongSoul(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_curSlot && m_curSlot.selected == true)
         {
            if(m_curSlot.getData().ball.soulBallLv == 100)
            {
               if(checkNum > 0)
               {
                  if(m_index >= 0)
                  {
                     _loc2_ = new PromptMsgCanCallBack("是否确认认主" + Str + "","系统提示",1,onGo);
                     _loc2_.yesLabel = "确认认主";
                     _loc2_.tipContent = "认主后放生仅返还50%培养材料";
                     PromptWindowControl.getInstance().prompt(_loc2_);
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("未选中武魂契约");
                  }
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("已装备天命兽");
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("选中武魂未满100级");
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未选中武魂");
         }
      }
      
      private function onGo() : void
      {
         AnimalCampSend.requestEquipSoulBeast(selectSlotId,m_specId,m_index + 1);
      }
      
      public function update(param1:int, param2:int) : void
      {
         var _loc4_:SoulChoiceGrid = null;
         var _loc7_:SoulSlotData = null;
         var _loc5_:int = 0;
         m_specId = param1;
         m_itemId = param2;
         if(!m_mainView)
         {
            return;
         }
         var _loc10_:PropBaseData = AnimalCampDataControl.getInstance().getBeastData(m_specId);
         var _loc3_:int = int(_loc10_.beastAbility);
         _loc10_.beastLvl = 1;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:BeastXmlData = SoulModel.getInstance().getBeastBase().getValue(m_itemId);
         if(_loc11_)
         {
            this.m_monsterAnimation.resetMonsterData(m_itemId);
            _loc8_ = _loc11_.startParam[0] + 2000 * _loc10_.beastAbility / 20 * _loc10_.beastLvl / 20;
            _loc6_ = int(_loc11_.startParam[1]);
            _loc9_ = int(_loc11_.startParam[2]);
         }
         var _loc12_:Array = [_loc8_,_loc6_,_loc9_,_loc3_];
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            txtList[_loc5_].text = _loc12_[_loc5_];
            _loc4_ = m_slotList[_loc5_];
            _loc7_ = SoulModel.getInstance().getSoul(_loc5_ + 1);
            if(_loc7_ && _loc7_.ball)
            {
               _loc4_.enabled = true;
               _loc4_.update(_loc7_);
            }
            else
            {
               _loc4_.enabled = false;
               _loc4_.clear();
            }
            _loc5_++;
         }
         m_txtBeastName.text = GameData.g_propList.getProp(m_itemId).name;
         updateCheck();
      }
      
      private function updateCheck() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(m_curSlot)
         {
            checkNum = 0;
            m_curSlotMovie = null;
            m_index = -1;
            _loc1_ = 0;
            _loc2_ = m_curSlot.getData().ball.beastList;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               m_mcCheckList[_loc3_].filters = null;
               m_mcCheckTageList[_loc3_].gotoAndStop(1);
               m_mcCheckTageList[_loc3_].mouseEnabled = true;
               m_mcCheckTageList[_loc3_].buttonMode = true;
               if(_loc2_[_loc3_][0])
               {
                  m_mcCheckList[_loc3_].filters = ColorTool.FILTER_GREY_COLOR;
                  m_mcCheckTageList[_loc3_].gotoAndStop(2);
                  m_mcCheckTageList[_loc3_].mouseEnabled = false;
               }
               else
               {
                  _loc1_++;
                  checkNum += 1;
                  m_mcCheckTageList[_loc3_].addEventListener("click",onCheckHandler);
                  m_mcCheckTageList[_loc3_].mouseEnabled = true;
                  m_mcCheckTageList[_loc3_].buttonMode = true;
               }
               _loc3_++;
            }
            if(m_curSlot.getData().ball.quality < 3)
            {
               m_mcCheckList[1].filters = ColorTool.FILTER_GREY_COLOR;
               m_mcCheckTageList[1].gotoAndStop(1);
               m_mcCheckTageList[1].mouseEnabled = false;
               checkNum -= 1;
            }
            if(m_curSlot.getData().ball.quality != 4)
            {
               m_mcCheckList[2].filters = ColorTool.FILTER_GREY_COLOR;
               m_mcCheckTageList[2].gotoAndStop(1);
               m_mcCheckTageList[2].mouseEnabled = false;
               checkNum -= 1;
            }
            if(_loc1_ == 3)
            {
               onCheckHandler(null);
            }
         }
      }
      
      private function onCheckHandler(param1:MouseEvent) : void
      {
         if(param1)
         {
            _slotMovie = param1.currentTarget as MovieClip;
            m_index = m_mcCheckTageList.indexOf(MovieClip(param1.currentTarget));
         }
         else
         {
            _slotMovie = m_mcCheckTageList[0] as MovieClip;
            m_index = 0;
         }
         if(m_curSlotMovie)
         {
            m_curSlotMovie.gotoAndStop(1);
         }
         m_curSlotMovie = _slotMovie;
         m_curSlotMovie.gotoAndStop(2);
      }
   }
}

