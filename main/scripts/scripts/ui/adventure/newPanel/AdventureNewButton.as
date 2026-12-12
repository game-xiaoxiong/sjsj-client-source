package ui.adventure.newPanel
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureMapPointData;
   import data.Adventure.AdventureModel;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_BitmapButton;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class AdventureNewButton extends Sprite
   {
      
      private var m_content:MovieClip;
      
      private var m_bitmapHint:ResetBitmap;
      
      private var m_group:AdventureGroup;
      
      private var m_pointData:AdventureMapPointData;
      
      private var m_overCallback:Function;
      
      private var m_outCallback:Function;
      
      private var m_index:int;
      
      private var m_lineShape:AdventureLine;
      
      private var m_mcPaoPao:MovieClip;
      
      public function AdventureNewButton()
      {
         super();
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      public function get group() : AdventureGroup
      {
         return m_group;
      }
      
      public function set overCallback(param1:Function) : void
      {
         m_overCallback = param1;
      }
      
      public function set outCallback(param1:Function) : void
      {
         m_outCallback = param1;
      }
      
      public function init(param1:AdventureMapPointData, param2:AdventureLine) : void
      {
         var _loc3_:F_BitmapButton = null;
         m_index = param1.id;
         m_lineShape = param2;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_Shipping_Button") as MovieClip;
         m_group = AdventureModel.getInstance().getGroupById(param1.groupId);
         m_pointData = param1;
         m_mcPaoPao = m_content["fla_mcPaoPao"];
         m_mcPaoPao.visible = false;
         if(m_group)
         {
            this.x = param1.positionX;
            this.y = param1.positionY;
            (m_content["fla_txtName"] as TextField).text = param1.name;
            (m_content["fla_textOpenTime"] as TextField).mouseEnabled = false;
            _loc3_ = new F_BitmapButton();
            m_content.addChild(_loc3_);
            _loc3_.addEventListener("complete",onResComplete);
            _loc3_.getBitmapData(param1.buttonRes);
            _loc3_.clickCallback = onClick;
            _loc3_.setRegisterPosition(0.5,1);
            _loc3_.addEventListener("mouseOver",onOverContent);
            _loc3_.addEventListener("mouseOut",onOutContent);
         }
         else
         {
            m_content.visible = false;
         }
         m_content.mouseEnabled = false;
         m_bitmapHint = new ResetBitmap();
         m_bitmapHint.x = 10;
         m_bitmapHint.y = -80;
         this.addChild(m_content);
         this.addChild(m_bitmapHint);
         this.mouseEnabled = false;
      }
      
      private function onOverContent(param1:MouseEvent) : void
      {
         if(m_overCallback != null)
         {
            m_overCallback(m_group);
         }
      }
      
      private function onOutContent(param1:MouseEvent) : void
      {
         if(m_outCallback != null)
         {
            m_outCallback(m_group);
         }
      }
      
      private function onResComplete(param1:Event) : void
      {
         var _loc2_:F_BitmapButton = param1.target as F_BitmapButton;
         _loc2_.removeEventListener("complete",onResComplete);
         var _loc3_:TextField = m_content["fla_textOpenTime"] as TextField;
         if(m_mcPaoPao)
         {
            m_mcPaoPao.x = 30;
            50;
            m_mcPaoPao.y = -100;
            20;
         }
         _loc3_.x = 34;
         _loc3_.y = -96;
      }
      
      private function onClick() : void
      {
         if(m_outCallback != null)
         {
            m_outCallback(m_group);
         }
         var _loc4_:Number = RoomControl.getInstance().createRoomTime;
         var _loc3_:Number = DateManage.getInstance().getCheckedTime().time / 1000;
         if(Math.abs(_loc3_ - _loc4_) <= 3)
         {
            return;
         }
         var _loc1_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(_loc1_);
         var _loc2_:AdventureData = AdventureModel.getInstance().getAdventureDataByGroupId(m_group.groupId);
         if(_loc2_)
         {
            if(_loc2_.ilimitZhuan != 0)
            {
               if(_loc5_.ball.soulRebirth == 0)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂不是转生武魂");
                  return;
               }
            }
            if(_loc2_.ilimitBeast != 0)
            {
               if(_loc5_.ball.beastId == 0)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂未携带天命兽");
                  return;
               }
               if(_loc5_.ball.soulBallLv != 100)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂天命兽未激活");
                  return;
               }
            }
            if(_loc5_.ball.stagePayOver || Boolean(_loc5_.ball.veteranOver))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("出战武魂已过期");
               return;
            }
         }
         AdventureMapContorl.getInstance().openToOneGroup(m_group);
      }
      
      public function update() : void
      {
         if(!m_group)
         {
            return;
         }
         var _loc3_:int = int(AdventureModel.getInstance().checkPointStatus(m_index));
         m_content.visible = true;
         if(m_pointData.linePosition)
         {
            m_lineShape.drawLine(new Point(m_pointData.linePosition[0],m_pointData.linePosition[1]),new Point(m_pointData.linePosition[2],m_pointData.linePosition[3]));
         }
         var _loc2_:String = "";
         switch(_loc3_ - 1)
         {
            case 0:
               _loc2_ = "";
               m_content.filters = null;
               (m_content["fla_txtLevel"] as TextField).text = m_pointData.levelDesc;
               break;
            case 1:
               _loc2_ = "SJ_Shipping_Hint_Gold";
               (m_content["fla_txtLevel"] as TextField).text = m_pointData.levelDesc;
               m_content.filters = null;
               break;
            case 2:
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
               (m_content["fla_txtLevel"] as TextField).text = "";
               break;
            case 3:
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
               (m_content["fla_txtLevel"] as TextField).text = "";
               break;
            case 4:
               _loc2_ = "SJ_Shipping_Hint_New";
               m_content.filters = null;
               (m_content["fla_txtLevel"] as TextField).text = m_pointData.levelDesc;
         }
         if(m_pointData.hasGold == 1 && _loc2_.length > 0)
         {
            m_bitmapHint.getBitmapDataByStr(_loc2_);
         }
         else
         {
            m_bitmapHint.bitmapData = null;
         }
         var _loc1_:String = AdventureMapContorl.getInstance().getActivityTimeDescByGroupId(m_group.groupId);
         if(_loc1_.length > 0)
         {
            if(AdventureMapContorl.getInstance().checkActivityOpenByGroupId(m_group.groupId))
            {
               if(m_group.iTimeLimitType == 0)
               {
                  (m_content["fla_textOpenTime"] as TextField).text = "双倍掉落已开启";
               }
               else
               {
                  (m_content["fla_textOpenTime"] as TextField).text = "副本已开启";
               }
            }
            else if(m_group.iTimeLimitType == 0)
            {
               (m_content["fla_textOpenTime"] as TextField).text = "" + _loc1_;
            }
            else
            {
               (m_content["fla_textOpenTime"] as TextField).text = "" + _loc1_;
            }
            m_mcPaoPao.visible = true;
         }
         else
         {
            (m_content["fla_textOpenTime"] as TextField).text = "";
            m_mcPaoPao.visible = false;
         }
      }
   }
}

