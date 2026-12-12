package func.MieMieYear.ui
{
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.MieMieYear.data.MieMieYearRedBagTreeData;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomModule;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class MieMieYearRedBagRecordItem extends F_displayPlugin
   {
      
      private var m_kParent:MieMieYearRedBagRecord;
      
      private var m_mcMain:MovieClip;
      
      private var m_mcPlayer:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_btnGoTown:SimpleButton;
      
      private var m_iIndex:int;
      
      private var m_kPlayer:PlayerData;
      
      public function MieMieYearRedBagRecordItem(param1:MovieClip, param2:int, param3:MieMieYearRedBagRecord)
      {
         super(param1);
         m_mcMain = param1;
         m_iIndex = param2;
         m_kParent = param3;
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         m_mcPlayer = m_mcMain["fla_mcPlayer"];
         m_mcPlayer.gotoAndStop(3);
         m_txtName = new F_label(m_mcMain["fla_txtName"]);
         m_txtName.text = "";
         m_btnGoTown = m_mcMain["fla_btnGoTown"];
      }
      
      private function RegisterEvent() : void
      {
         m_btnGoTown.addEventListener("click",OnBtnGoTownClicked);
      }
      
      private function OnBtnGoTownClicked(param1:MouseEvent) : void
      {
         if(!m_kPlayer || m_kPlayer.id == GameData.me.id)
         {
            return;
         }
         MieMieYearControl.getInstance().closePanel(21);
         MieMieYearControl.getInstance().closePanel(22);
         MieMieYearControl.getInstance().closePanel(23);
         PlayerKingdomControl.getInstance().setFriendData(m_kPlayer);
         OtherKingdomModule.getInstance().openView(m_kPlayer.id);
      }
      
      public function Update() : void
      {
         var _loc1_:Boolean = MieMieYearControl.getInstance().otherKingdomData.playerData.id == GameData.me.id;
         var _loc2_:MieMieYearRedBagTreeData = _loc1_ ? MieMieYearControl.getInstance().selfPlayerTree : MieMieYearControl.getInstance().curPlayerTree;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:int = (m_kParent.page - 1) * 6 + m_iIndex;
         if(_loc3_ > _loc2_.vecHang.length)
         {
            m_mcPlayer.gotoAndStop(3);
            m_txtName.text = "";
         }
         else
         {
            m_kPlayer = _loc2_.vecHang[_loc3_ - 1];
            m_txtName.text = m_kPlayer.name;
            m_mcPlayer.gotoAndStop(m_kPlayer.sex);
         }
      }
   }
}

