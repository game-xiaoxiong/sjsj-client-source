package ui.pkkingevaluate
{
   import control.data.PKKingDanData;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import render.role.PlayerFashion;
   import uiComponent.button.F_button;
   import uiComponent.window.WindowPage;
   import utils.DateManage;
   
   public class PKKingEvaluateSecond extends WindowPage
   {
      
      private var m_btnGo:F_button;
      
      private var m_fashionHolder:PlayerFashion;
      
      private var m_mcFashion:MovieClip;
      
      private var m_txtInfo:TextField;
      
      private var m_txtContentArr:Array;
      
      public function PKKingEvaluateSecond(param1:MovieClip, param2:int, param3:DisplayObjectContainer = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initName() : void
      {
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_mcFashion = m_content["fla_mcFashion"];
         var _loc1_:MovieClip = m_mcFashion["fla_mcClosthesHodler"];
         m_fashionHolder = new PlayerFashion();
         _loc1_.addChild(m_fashionHolder);
         m_txtInfo = m_content["fla_txtNewGame"];
         m_txtContentArr = [];
         m_txtContentArr[3] = "时间：3月1日--3月31日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第七赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第七赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[4] = "时间：4月1日--4月30日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第八赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第八赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[1] = "时间：1月1日--1月31日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第五赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第五赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[2] = "时间：2月1日--2月28日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第六赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第六赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[5] = "时间：5月1日--5月31日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第九赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第九赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[6] = "时间：6月1日--6月30日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第十赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第十赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[7] = "时间：7月1日--7月31日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第十一赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第十一赛季开启，新赛季时装已经出现，小武将们要加油哦！";
         m_txtContentArr[8] = "时间：8月1日--8月31日\n    （每天13:00-15:00、19:00-21:00）\n\n参与：出战武魂为50级以上武魂\n\n第十二赛季火热开启！在上一赛季中，小武将们奋力厮杀，为了得到称号和时装不断的努力、磨练、对抗，最终已经得出了本赛季结果。同时第十二赛季开启，新赛季时装已经出现，小武将们要加油哦！";
      }
      
      private function resetFashionShow(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:PlayerData = new PlayerData();
         _loc3_.sex = GameData.me.sex;
         var _loc4_:Array = param1.split(/,/);
         for each(var _loc6_:String in _loc4_)
         {
            _loc2_ = _loc6_.split(",");
            _loc5_ = GameData.g_propList.getProp(_loc2_[0]);
            if(!_loc5_ || _loc5_.ItemKind1 != 1)
            {
               continue;
            }
            switch(int(_loc5_.ItemKind2) - 7)
            {
               case 0:
                  _loc3_.suitHeadId = _loc5_.itemId;
                  break;
               case 1:
                  _loc3_.suitSoulId = _loc5_.itemId;
                  break;
               case 2:
                  _loc3_.suitWeaponId = _loc5_.itemId;
                  break;
               case 3:
                  _loc3_.suitBackId = _loc5_.itemId;
                  break;
               case 13:
                  _loc3_.suiteFace = _loc5_.itemId;
                  break;
               case 14:
                  _loc3_.suiteTrousers = _loc5_.itemId;
                  break;
               case 15:
                  _loc3_.suiteShoes = _loc5_.itemId;
                  break;
               case 16:
                  _loc3_.suiteBackground = _loc5_.itemId;
            }
         }
         m_fashionHolder.reset(_loc3_);
      }
      
      override public function addInit() : void
      {
         m_btnGo.addEventListener("click",onGo);
         var _loc3_:Date = DateManage.getInstance().getCheckedTime();
         var _loc1_:int = _loc3_.monthUTC + 1;
         var _loc2_:String = PKKingDanData.instance.getDanInfo("SuitIds",_loc1_);
         m_txtInfo.text = m_txtContentArr[_loc1_] == null ? "这一赛季也要加油哦" : m_txtContentArr[_loc1_];
         resetFashionShow(_loc2_);
      }
      
      override public function removeInit() : void
      {
         m_btnGo.removeEventListener("click",onGo);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         PKKingEvaluateControl.instance.closePKKingEvaluatePanel();
      }
   }
}

