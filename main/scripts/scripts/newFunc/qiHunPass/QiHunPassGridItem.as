package newFunc.qiHunPass
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   
   public class QiHunPassGridItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_defaultX:Number;
      
      private var m_mcQuality:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtNum:TextField;
      
      private var m_avatar:ResetBitmap;
      
      private var m_mcSoulHolder:MovieClip;
      
      public function QiHunPassGridItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_defaultX = m_content.x;
         m_mcQuality = m_content["fla_mcQuality"];
         m_mcQuality.gotoAndStop(1);
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcState.visible = false;
         m_mcState.mouseEnabled = false;
         m_txtNum = m_content["fla_txtNum"];
         m_txtNum.text = "";
         m_gridReward = new F_absGrid(0,m_content["fla_mcIcon"]);
         m_avatar = new ResetBitmap();
         m_mcSoulHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcSoulHolder.addChild(m_avatar);
         m_mcSoulHolder.visible = false;
         m_mcSoulHolder.mouseEnabled = false;
         m_mcSoulHolder.x = -5;
         m_mcSoulHolder.y = -5;
      }
      
      public function update(param1:Array) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         if(param1 != null)
         {
            _loc4_ = GameData.g_propList.getProp(param1[0]);
            _loc2_ = int(param1.length > 2 ? int(param1[2]) : 1);
            m_txtNum.text = param1[1];
            m_mcQuality.gotoAndStop(_loc4_.quality);
            m_gridReward.addOrUpdateIcon(_loc4_);
            m_gridReward.getGridIcon().showQualityEff = false;
            m_mcSoulHolder.visible = false;
            if(_loc4_.ItemKind2 == 157 && _loc4_.descString != null && _loc4_.descString.length > 0)
            {
               _loc3_ = String(_loc4_.descString[0]).split(",");
               _loc5_ = int(_loc3_[0]);
               if(_loc5_ > 0)
               {
                  m_avatar.getBitmapDataByStr("avatar_qihunyiji_" + _loc5_);
                  m_mcSoulHolder.visible = true;
               }
            }
            if(_loc2_ == 2)
            {
               m_mcState.gotoAndStop(2);
            }
            else
            {
               m_mcState.gotoAndStop(1);
            }
            m_mcState.visible = m_type != 3;
            m_content.visible = true;
         }
         else
         {
            m_mcSoulHolder.visible = false;
            m_content.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_gridReward)
         {
            m_gridReward.render(param1);
         }
      }
      
      public function setCardPosition(param1:int) : void
      {
         if(m_type == 3)
         {
            switch(param1 - 1)
            {
               case 0:
                  m_content.x = 480;
                  break;
               case 1:
                  m_content.x = 453 + 65 * (m_index - 1);
                  break;
               case 2:
                  m_content.x = 427 + 65 * (m_index - 1);
                  break;
               case 3:
                  m_content.x = 377 + 65 * (m_index - 1);
                  break;
               case 4:
                  m_content.x = 347 + 65 * (m_index - 1);
                  break;
               case 5:
                  m_content.x = 317 + 65 * (m_index - 1);
                  break;
               case 6:
                  m_content.x = 267 + 65 * (m_index - 1);
                  break;
               case 7:
                  m_content.x = m_defaultX;
            }
         }
         else
         {
            m_content.x = m_defaultX;
         }
      }
   }
}

