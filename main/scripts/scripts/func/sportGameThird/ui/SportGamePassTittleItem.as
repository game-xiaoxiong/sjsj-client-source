package func.sportGameThird.ui
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGamePassTittleConfigData;
   import func.sportGameThird.data.SportGamePassTittleConfigDataItem;
   import func.sportGameThird.protocal.SportSend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class SportGamePassTittleItem extends F_displayPlugin
   {
      
      private var m_mcMain:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtNeedScore:F_label;
      
      private var m_txtMyScore:F_label;
      
      private var m_btnGetTittle:SimpleButton;
      
      private var m_idTittle:int;
      
      private var m_iScore:int;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcNoReach:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      public function SportGamePassTittleItem(param1:MovieClip, param2:int)
      {
         super(param1);
         m_mcMain = param1;
         m_idTittle = param2;
         InitUI();
         RegisterEvent();
         if(m_idTittle == 0)
         {
            m_mcMain.visible = false;
         }
      }
      
      private function InitUI() : void
      {
         m_txtName = new F_label(m_mcMain["fla_txtName"]);
         m_txtNeedScore = new F_label(m_mcMain["fla_txtNeedScore"]);
         m_btnGetTittle = m_mcMain["fla_btnGetTittle"];
         m_mcBg = m_mcMain["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcNoReach = m_mcMain["fla_mcNoReach"];
         m_mcHad = m_mcMain["fla_mcHad"];
         m_mcHad.mouseEnabled = false;
         m_mcHad.mouseChildren = false;
         m_mcHad.visible = false;
         m_mcMain.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      private function RegisterEvent() : void
      {
         m_mcMain.addEventListener("click",OnBtnGetTittleClicked);
      }
      
      public function Update() : void
      {
         var _loc3_:SportGamePassTittleConfigDataItem = null;
         _loc3_ = SportGamePassTittleConfigData.getInstance().GetPassTittle(m_idTittle);
         if(_loc3_)
         {
            m_txtName.text = _loc3_.Desc;
            m_txtNeedScore.text = String(_loc3_.SportsScore);
            m_iScore = _loc3_.SportsScore;
            if(SportGameThirdControl.getInstance().m_FinalGrade < _loc3_.SportsScore)
            {
               m_mcMain.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcNoReach.visible = true;
               m_mcBg.gotoAndStop(1);
            }
            else
            {
               m_mcMain.filters = null;
               m_mcNoReach.visible = false;
               m_mcBg.gotoAndStop(2);
            }
         }
         else
         {
            m_txtName.text = "";
            m_txtNeedScore.text = "";
            m_iScore = 0;
         }
         var _loc4_:int = int(GameData.me.country);
         if(_loc4_ == 0)
         {
            _loc4_ = 1;
         }
         if(m_idTittle == 0)
         {
            return;
         }
         if(m_idTittle == -1)
         {
            m_iScore = SportGamePassTittleConfigData.getInstance().getNationScore(_loc4_);
            m_txtNeedScore.text = String(m_iScore);
         }
         var _loc1_:SportGamePassTittleConfigDataItem = SportGamePassTittleConfigData.getInstance().GetPassTittle(GameData.me.curPassTitle);
         if(_loc1_ && (_loc1_.SportsScore >= m_iScore || _loc1_.TittleType == 3))
         {
            m_btnGetTittle.visible = false;
         }
         else if(SportGameThirdControl.getInstance().m_FinalGrade >= m_iScore)
         {
            m_btnGetTittle.mouseEnabled = true;
            m_btnGetTittle.filters = [];
         }
         else
         {
            m_btnGetTittle.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGetTittle.mouseEnabled = false;
         }
         m_txtName.textColor = 6684672;
         var _loc2_:int = SportGamePassTittleConfigData.getInstance().m_iGetId;
         m_mcHad.visible = _loc2_ == m_idTittle;
         if(_loc1_)
         {
            switch(_loc1_.TittleType - 2)
            {
               case 0:
                  if(_loc1_.TittleID == m_idTittle)
                  {
                     m_txtName.textColor = 16711680;
                  }
                  break;
               case 1:
                  if(m_idTittle == -1)
                  {
                     m_txtName.textColor = 16711680;
                     m_mcHad.visible = true;
                  }
            }
         }
         _loc3_ = SportGamePassTittleConfigData.getInstance().GetPassTittle(m_idTittle);
         if(_loc3_)
         {
            m_txtName.text = _loc3_.Desc;
         }
      }
      
      private function OnBtnGetTittleClicked(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = 0;
         if(GameData.me.country == 0)
         {
            _loc4_ = "你还没加入任何国家!";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc3_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         if(m_idTittle != -1)
         {
            SportSend.setCurPassTitle(m_idTittle);
         }
         else
         {
            _loc2_ = SportGamePassTittleConfigData.getInstance().GetTopTitle(GameData.me.country).TittleID;
            SportSend.setCurPassTitle(_loc2_);
         }
      }
   }
}

