package ui.social.relation
{
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class TeamMemberRelationGrid extends F_displayPlugin
   {
      
      private var m_frame:MovieClip;
      
      private var m_txtReLationLv:F_label;
      
      private var m_mcRelation:MovieClip;
      
      private var m_index:int;
      
      public function TeamMemberRelationGrid(param1:int, param2:MovieClip)
      {
         super(param2);
         m_frame = param2;
         m_index = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtReLationLv = new F_label(m_frame["fla_txtRelationLvl"]);
         m_txtReLationLv.htmlText = "";
         m_mcRelation = m_frame["fla_mcRelation"];
         m_mcRelation.gotoAndStop(1);
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         m_mcRelation.visible = _loc2_ > 0;
         m_mcRelation.gotoAndStop(_loc2_);
         switch(_loc2_ - 3)
         {
            case 0:
            case 1:
            case 2:
               this.m_txtReLationLv.htmlText = "<font color=\'#ffffff\'>Lv." + _loc3_ + "</font>";
               break;
            default:
               this.m_txtReLationLv.htmlText = "";
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

