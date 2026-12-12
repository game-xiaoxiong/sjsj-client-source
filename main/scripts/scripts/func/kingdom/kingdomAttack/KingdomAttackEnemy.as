package func.kingdom.kingdomAttack
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.data.WallBuildingData;
   import ui.commonComponent.CommonSubUI;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class KingdomAttackEnemy extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_txtSoul:TextField;
      
      private var m_txtWall:TextField;
      
      private var m_txtDuration:TextField;
      
      private var m_animation:MovieClip;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_mcIcon:MovieClip;
      
      public function KingdomAttackEnemy(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtDuration = m_content["fla_mcInfo"]["fla_txtDurability"];
         m_txtSoul = m_content["fla_mcInfo"]["fla_txtSoul"];
         m_txtName = m_content["fla_mcInfo"]["fla_txtName"];
         m_txtWall = m_content["fla_mcInfo"]["fla_txtWall"];
         m_mcIcon = m_content["fla_mcInfo"]["fla_mcNationFlag"];
         m_mcSoulHolder = m_content["fla_mcSoul"];
         m_resetBitmap = new ResetBitmap();
         m_mcSoulHolder.addChild(m_resetBitmap);
         m_animation = m_content as MovieClip;
         m_animation.gotoAndStop(1);
      }
      
      override public function abs_update() : void
      {
         var _loc1_:String = null;
         super.abs_update();
         var _loc2_:WallBuildingData = KingdomAttackControl.getInstance().curWallData;
         if(_loc2_.curSoul)
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getBodyName(_loc2_.curSoul.itemId);
            m_resetBitmap.getBitmapDataByStr(_loc1_);
            m_txtDuration.text = _loc2_.duration.toString() + "%";
            m_txtSoul.text = StringUtil.format("Lv.{0} {1}",_loc2_.curSoul.soulBallLv,_loc2_.curSoul.name);
            m_txtName.text = _loc2_.playerName;
            m_txtWall.text = StringUtil.format("{0}级城墙",_loc2_.level);
            m_mcIcon.gotoAndStop(_loc2_.camp);
         }
         else
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getBodyName(10073);
            m_resetBitmap.getBitmapDataByStr(_loc1_);
            m_txtDuration.text = _loc2_.duration.toString() + "%";
            m_txtSoul.text = StringUtil.format("Lv.{0} {1}",(60 - _loc2_.level).toString(),"城池管家");
            m_txtName.text = _loc2_.playerName;
            m_txtWall.text = StringUtil.format("{0}级城墙",_loc2_.level);
            m_mcIcon.gotoAndStop(_loc2_.camp);
         }
      }
      
      public function afterSearch() : void
      {
         abs_update();
         (m_content as MovieClip).gotoAndPlay(1);
      }
   }
}

