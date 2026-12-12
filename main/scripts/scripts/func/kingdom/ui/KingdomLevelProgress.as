package func.kingdom.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonSubUI;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class KingdomLevelProgress extends CommonSubUI
   {
      
      private var m_progressVec:Vector.<MovieClip>;
      
      private var m_txtVec:Vector.<TextField>;
      
      private var m_buildingId:int;
      
      public function KingdomLevelProgress(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         m_buildingId = param3;
         super(param1,param2,0);
      }
      
      public function get buildingId() : int
      {
         return m_buildingId;
      }
      
      public function set buildingId(param1:int) : void
      {
         m_buildingId = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_progressVec = new Vector.<MovieClip>();
         m_txtVec = new Vector.<TextField>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_progressVec.push(m_content["fla_mcNeed" + _loc1_]);
            m_txtVec.push(m_content["fla_txt" + _loc1_]);
            _loc1_++;
         }
      }
      
      override public function abs_update() : void
      {
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:String = null;
         super.abs_update();
         var _loc3_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         var _loc5_:int = _loc3_.level;
         var _loc6_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(m_buildingId,_loc5_);
         if(!_loc6_ || _loc6_.length == 0)
         {
            this.visible = true;
            _loc7_ = 0;
            while(_loc7_ < m_txtVec.length)
            {
               m_progressVec[_loc7_].visible = true;
               m_txtVec[_loc7_].visible = true;
               m_txtVec[_loc7_].text = "已满级";
               _loc7_++;
            }
         }
         else
         {
            _loc7_ = 0;
            while(_loc7_ < m_txtVec.length)
            {
               m_progressVec[_loc7_].visible = false;
               m_txtVec[_loc7_].visible = false;
               _loc7_++;
            }
            _loc9_ = int(_loc6_[34]);
            _loc1_ = int(_loc6_[33]);
            _loc2_ = KingdomDataControl.getInstance().getRealResNumByType(34);
            _loc8_ = KingdomDataControl.getInstance().getRealResNumByType(33);
            if(_loc9_ > 0)
            {
               m_progressVec[0].visible = true;
               m_txtVec[0].visible = true;
               if(_loc9_ > _loc2_)
               {
                  _loc4_ = "\'#ff0000\'";
               }
               else
               {
                  _loc4_ = "\'#00ff00\'";
               }
               m_txtVec[0].htmlText = StringUtil.format("<font color={2}>{0}</font>/{1}",_loc2_,_loc9_,_loc4_);
            }
            if(_loc1_ > 0)
            {
               m_progressVec[1].visible = true;
               m_txtVec[1].visible = true;
               if(_loc1_ > _loc8_)
               {
                  _loc4_ = "\'#ff0000\'";
               }
               else
               {
                  _loc4_ = "\'#00ff00\'";
               }
               m_txtVec[1].htmlText = StringUtil.format("<font color={2}>{0}</font>/{1}",_loc8_,_loc1_,_loc4_);
            }
         }
      }
   }
}

