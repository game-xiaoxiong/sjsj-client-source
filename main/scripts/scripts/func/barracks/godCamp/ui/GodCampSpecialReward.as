package func.barracks.godCamp.ui
{
   import data.GameData;
   import data.ServerList;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import func.barracks.protocal.GodCampSend;
   import ui.commonComponent.CommonSubUI;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   import wx.core.UIComponent;
   
   public class GodCampSpecialReward extends CommonSubUI
   {
      
      private var m_txtEnergy:TextField;
      
      private var m_txtVality:TextField;
      
      private var m_btnEnergy:SimpleButton;
      
      private var m_btnVality:SimpleButton;
      
      private var m_funcData:GodCampBuildingData;
      
      private var m_mcEnergy:MovieClip;
      
      private var m_mcVali:MovieClip;
      
      public function GodCampSpecialReward(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtEnergy = m_content["fla_txtEnergyNum"];
         m_txtVality = m_content["fla_txtActivityNum"];
         m_btnEnergy = m_content["fla_btnGetEnergy"];
         m_btnVality = m_content["fla_btnGetActivity"];
         m_mcEnergy = m_content["fla_mcExp"];
         m_mcVali = m_content["fla_mcVit"];
         m_btnEnergy.addEventListener("click",onGetEnergy);
         m_btnVality.addEventListener("click",onGetVality);
         m_funcData = GodCampControl.getInstance().godCampFuncData;
      }
      
      private function onGetVality(param1:MouseEvent) : void
      {
         if(m_funcData.myMemberData.getVali > 0)
         {
            GodCampSend.request_get_barracks_vitality();
         }
      }
      
      private function onGetEnergy(param1:MouseEvent) : void
      {
         if(m_funcData.myMemberData.getEnergy > 0)
         {
            GodCampSend.request_get_barracks_energy();
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_txtEnergy.text = m_funcData.myMemberData.getEnergy.toString();
         m_txtVality.text = m_funcData.myMemberData.getVali.toString();
         m_txtEnergy.visible = false;
         m_txtVality.visible = false;
         m_btnEnergy.visible = false;
         m_btnVality.visible = false;
         m_mcEnergy.visible = false;
         m_mcVali.visible = false;
         if(GodCampFuncCfg.checkHaveRight(m_funcData.myMemberData.memberType - 1,8))
         {
            m_txtEnergy.visible = true;
            m_btnEnergy.visible = true;
            m_mcEnergy.visible = true;
         }
         if(GodCampFuncCfg.checkHaveRight(m_funcData.myMemberData.memberType - 1,9))
         {
            m_txtVality.visible = true;
            m_btnVality.visible = true;
            m_mcVali.visible = true;
         }
         var _loc1_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "godCampId":m_funcData.godcampId,
            "godCampName":m_funcData.godCampName,
            "energy":m_funcData.myMemberData.getEnergy.toString(),
            "Vality":m_funcData.myMemberData.getVali.toString()
         });
         ReportLogUtils.send(_loc1_,"myGodCampReward");
      }
   }
}

