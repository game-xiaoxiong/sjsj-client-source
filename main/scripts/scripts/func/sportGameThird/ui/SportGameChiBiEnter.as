package func.sportGameThird.ui
{
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class SportGameChiBiEnter extends CommonWindow
   {
      
      private var m_data:SportChiBiData;
      
      private var m_mcPlayerFashion:PlayerFashion;
      
      private var m_txtPlayerName:F_playerName;
      
      private var m_btnEnter:SimpleButton;
      
      private var m_soulVec:Vector.<SportGameItemChooseSoul>;
      
      public function SportGameChiBiEnter(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcPlayerFashion = new PlayerFashion();
         m_mainView["fla_mcLittleHead"]["fla_mcPlayerHeadHolder"].addChild(m_mcPlayerFashion);
         m_txtPlayerName = new F_playerName(m_mainView["f_txtName"]);
         m_txtPlayerName.showFrame = true;
         m_txtPlayerName.update(GameData.me);
         m_btnEnter = m_mainView["fla_btnEnter"];
         m_btnEnter.addEventListener("click",onEnterClick);
         m_soulVec = new Vector.<SportGameItemChooseSoul>();
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_soulVec.push(new SportGameItemChooseSoul(m_mainView["fla_mcSoul" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_data = SportGameThirdControl.getInstance().dataChiBi;
      }
      
      private function onEnterClick(param1:MouseEvent) : void
      {
         if(m_data.gameStatus == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("本次征战队伍已全军覆没，请明天再来");
         }
         else if(m_data.gameStatus == 3)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已经全部通关，请明天再来");
         }
         else if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            RoomControl.getInstance().requestAccessToOnePass(m_data.curCfgPoint.passId);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameChiBi";
         mainViewClass = "SportGameChiBi_EnterPanel_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         var _loc4_:String = null;
         var _loc2_:PropBaseData = null;
         super.updateWhenMainDataChange();
         m_mcPlayerFashion.reset(GameData.me);
         var _loc3_:Array = m_data.fightSoulList;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            _loc4_ = _loc3_[_loc1_];
            _loc2_ = GameData.g_goodsList.getItem(_loc4_);
            m_soulVec[_loc1_].setItemId(_loc4_);
            if(_loc1_ < m_data.curSoulIndex - 1)
            {
               m_soulVec[_loc1_].setHp(0,100);
               m_soulVec[_loc1_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else if(_loc1_ == m_data.curSoulIndex - 1)
            {
               m_soulVec[_loc1_].setHp(m_data.curSoulHP,100);
               m_soulVec[_loc1_].content.filters = null;
            }
            else if(_loc1_ < _loc3_.length)
            {
               m_soulVec[_loc1_].setHp(100,100);
               m_soulVec[_loc1_].content.filters = null;
            }
            else
            {
               m_soulVec[_loc1_].setHp(0,100);
               m_soulVec[_loc1_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc1_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

