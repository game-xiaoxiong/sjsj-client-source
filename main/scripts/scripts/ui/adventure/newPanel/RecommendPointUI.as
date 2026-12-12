package ui.adventure.newPanel
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import uiComponent.text.F_label;
   
   public class RecommendPointUI
   {
      
      private var m_content:MovieClip;
      
      private var m_txtPointName:F_label;
      
      private var m_btnGo:SimpleButton;
      
      private var m_advId:int;
      
      public function RecommendPointUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_txtPointName = new F_label(m_content["fla_txtName"]);
         m_txtPointName.bold = true;
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onMouseClick);
      }
      
      public function resetData(param1:int) : void
      {
         var _loc3_:PassData = null;
         m_advId = param1;
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(_loc2_)
         {
            _loc3_ = GameData.g_passKeyBox.getValue(_loc2_.passId);
            if(_loc3_)
            {
               m_txtPointName.text = _loc3_.name;
            }
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc3_:PassData = null;
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(m_advId);
         if(_loc2_)
         {
            _loc3_ = GameData.g_passKeyBox.getValue(_loc2_.passId);
            if(_loc3_)
            {
               AdventureMapContorl.getInstance().openToPass(m_advId);
            }
         }
      }
   }
}

