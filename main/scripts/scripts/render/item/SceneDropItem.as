package render.item
{
   import control.IRenderControl;
   import control.data.DataBackpackControl;
   import control.data.DataSkillControl;
   import control.load.IBitmapDataHolder;
   import control.player.RoleDropItemControl;
   import data.ActionData;
   import data.BuffData;
   import data.GameData;
   import data.IActionDataHolder;
   import data.SceneDropItemData;
   import data.mine.MineInfo;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.DropShadowFilter;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import net.protocol.mine.Send;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.sceneEffect.CollectView;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   
   public class SceneDropItem extends Sprite implements IRenderItem
   {
      
      private static const PACKAGE_STR:String = "render.item.SceneDropItem";
      
      public static const t_fstStyle:String = "font-family:宋体;font-size:13;font-weight:lighter;color:#5ae200;";
      
      public static const t_secStyle:String = "font-family:宋体;font-size:13;font-weight:lighter;color:#ffcc00;";
      
      private var m_data:SceneDropItemData;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_renderManager:IRenderControl;
      
      private var m_body:CellGraphicsWrapper;
      
      private var m_info:MineInfo;
      
      private var collectView:CollectView;
      
      public function SceneDropItem(param1:SceneDropItemData, param2:IActionDataHolder, param3:IBitmapDataHolder, param4:IRenderControl)
      {
         super();
         this.m_data = param1;
         this.m_bitmapDataHolder = param3;
         this.m_actionDataHolder = param2;
         this.m_renderManager = param4;
         this.init();
      }
      
      public function refresh(param1:int) : void
      {
         this.graphics.clear();
         this.m_body.render(param1);
         this.x = this.m_data.x;
         this.y = this.m_data.y;
      }
      
      public function state() : int
      {
         return this.m_data.state;
      }
      
      public function get mineInfo() : MineInfo
      {
         return this.m_info;
      }
      
      private function init() : void
      {
         var _loc3_:TextField = null;
         var _loc4_:BuffData = null;
         var _loc1_:PropBaseData = null;
         this.mouseChildren = false;
         this.mouseEnabled = true;
         this.buttonMode = true;
         m_body = new CellGraphicsWrapper(m_bitmapDataHolder,graphics,9);
         var _loc2_:ActionData = m_actionDataHolder.getSceneDropItemActionData(m_data.actId);
         m_body.reset(_loc2_);
         refresh(0);
         if(m_data.dropType == 0)
         {
            _loc4_ = DataSkillControl.getInstance().readBuffCFG(m_data.actId);
            if(_loc4_)
            {
               _loc3_ = this.getTextFiled(_loc4_.name,true);
            }
         }
         else
         {
            _loc1_ = GameData.g_propList.getProp(m_data.actId);
            if(_loc1_)
            {
               _loc3_ = this.getTextFiled(_loc1_.name,true);
            }
         }
         if(!_loc3_)
         {
            if(_loc2_)
            {
               _loc3_ = this.getTextFiled(_loc2_.itemName,true);
            }
         }
         if(!_loc3_)
         {
            _loc3_ = this.getTextFiled("天外来物",true);
         }
         _loc3_.x = -20;
         _loc3_.y = -50;
         this.addChild(_loc3_);
      }
      
      public function cancelCollect() : void
      {
         if(this.state() == 0)
         {
            trace("cancelCollect error:这个不是一个矿。");
            return;
         }
         if(this.collectView == null)
         {
            trace("cancelCollect error: View is null.");
            return;
         }
         this.m_data.state = 1;
         this.collectView.interrup();
         collectView.removeEventListener(CollectView.COMPLETE_EVENT,handleComit);
         this.collectView.destroy();
         this.collectView = null;
         Send.cancelCollect();
      }
      
      public function touchItem() : void
      {
         var _loc1_:PropBaseData = null;
         if(this.state() == 0)
         {
            return;
         }
         if(this.m_info == null)
         {
            return;
         }
         if(this.collectView != null && this.collectView.isUsing)
         {
            return;
         }
         if(this.m_info.tools != 0 && DataBackpackControl.getInstance().getPropDataBySubType(this.m_info.tools) == null)
         {
            _loc1_ = GameData.g_propList.getProp(this.m_info.tools);
            if(_loc1_ == null)
            {
               LogManager.logTrace("render.item.SceneDropItem","未能找到挖矿工具基本信息。");
               return;
            }
            PromptControl.getInstance().autoDestroyText("没有找到采集工具 [" + _loc1_.name + "]");
            return;
         }
         if(this.m_info.minLv > GameData.me.level)
         {
            PromptControl.getInstance().autoDestroyText("采集这个 " + this.m_info.name + " 需要等级 " + this.m_info.minLv + " 以上");
            return;
         }
         if(this.m_info.maxLv < GameData.me.level)
         {
            PromptControl.getInstance().autoDestroyText("你的等级太高啦。");
            return;
         }
         this.collectView = new CollectView(this.m_info);
         collectView.x = 0 - collectView.width / 2;
         collectView.y = 0 - collectView.height - 60;
         collectView.start();
         addChild(collectView);
         collectView.addEventListener(CollectView.COMPLETE_EVENT,handleComit);
         Send.startCollect(this.m_data.id);
         this.m_data.state = 2;
      }
      
      private function handleComit(param1:Event) : void
      {
         this.m_data.state = 1;
         collectView.removeEventListener(CollectView.COMPLETE_EVENT,handleComit);
         Send.commitCollect(this.m_data.id);
         this.collectView.destroy();
         this.collectView = null;
         RoleDropItemControl.getInstance().onCollectComplete();
      }
      
      private function getTextFiled(param1:String, param2:Boolean) : TextField
      {
         var _loc5_:StyleSheet = null;
         var _loc3_:StyleSheet = null;
         var _loc6_:StyleSheet = null;
         var _loc4_:Array = null;
         if(!_loc3_)
         {
            _loc3_ = new StyleSheet();
            _loc3_.parseCSS(".r{font-family:宋体;font-size:13;font-weight:lighter;color:#5ae200;}");
         }
         if(!_loc6_)
         {
            _loc6_ = new StyleSheet();
            _loc6_.parseCSS(".r{font-family:宋体;font-size:13;font-weight:lighter;color:#ffcc00;}");
         }
         if(!_loc4_)
         {
            _loc4_ = [new DropShadowFilter(0,0,3,1,2,2,101,1)];
         }
         if(param2)
         {
            _loc5_ = _loc3_;
         }
         else
         {
            _loc5_ = _loc6_;
         }
         var _loc7_:TextField = new TextField();
         _loc7_.styleSheet = _loc5_;
         _loc7_.border = false;
         _loc7_.autoSize = "left";
         _loc7_.filters = _loc4_;
         _loc7_.wordWrap = false;
         _loc7_.multiline = false;
         _loc7_.text = "<span class=\"r\">" + param1 + "</span>";
         return _loc7_;
      }
      
      public function get id() : int
      {
         return this.m_data.id;
      }
      
      public function get data() : SceneDropItemData
      {
         return this.m_data;
      }
      
      public function destroy() : void
      {
         this.m_body.destroy();
         this.m_renderManager.removeItem(this);
         this.graphics.clear();
         this.m_bitmapDataHolder = null;
         this.m_renderManager = null;
         this.m_actionDataHolder = null;
         this.m_body = null;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

