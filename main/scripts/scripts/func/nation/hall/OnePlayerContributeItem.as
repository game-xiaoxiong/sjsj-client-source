package func.nation.hall
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.nation.UnitedNationsModule;
   import render.role.PlayerFashion;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   
   public class OnePlayerContributeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_textContribute:F_label;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_mcNationIcon:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      public function OnePlayerContributeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textContribute = new F_label(m_content["fla_textContribute"] as TextField);
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_mcNationIcon = m_content["fla_mcNationIcon"] as MovieClip;
         m_mcNationIcon.gotoAndStop(1);
         m_fashion = new PlayerFashion();
         (m_content["fla_mcPlayerHolder"] as MovieClip).addChild(m_fashion);
      }
      
      public function refresh() : void
      {
         var _loc1_:OneGoldenRankInfo = UnitedNationsModule.getInstance().getGoldenRankInfoByIndex(this.m_index);
         if(_loc1_)
         {
            this.m_textPlayerName.update(_loc1_.playerData);
            this.m_mcNationIcon.gotoAndStop(_loc1_.nation);
            this.m_fashion.reset(_loc1_.playerData);
            m_textContribute.text = _loc1_.contribute.toString();
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

