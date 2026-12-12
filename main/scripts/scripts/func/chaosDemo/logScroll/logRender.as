package func.chaosDemo.logScroll
{
   import cfg.Global;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.chaosDemo.ChaosDemoControl;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class logRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:logData;
      
      private var m_selected:Boolean;
      
      private var m_txtRank:F_label;
      
      private var m_txtTotalDmg:F_label;
      
      private var m_playerList:Vector.<TextField>;
      
      private var m_playerDMGList:Vector.<TextField>;
      
      private var m_avatarVec:Vector.<ResetBitmap>;
      
      private var m_heroHolderList:Vector.<MovieClip>;
      
      private var m_mcBgVec:Vector.<MovieClip>;
      
      private var m_data:Array;
      
      public function logRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new logRender();
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         var _loc1_:TextField = null;
         var _loc5_:TextField = null;
         var _loc6_:ResetBitmap = null;
         var _loc2_:MovieClip = null;
         var _loc4_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_ChaosDemo_LogItem") as MovieClip;
         m_txtRank = new F_label(m_achRender["fla_txtRank"]);
         m_txtTotalDmg = new F_label(m_achRender["fla_txtTotalDmg"]);
         m_playerList = new Vector.<TextField>();
         m_playerDMGList = new Vector.<TextField>();
         m_avatarVec = new Vector.<ResetBitmap>();
         m_heroHolderList = new Vector.<MovieClip>();
         m_mcBgVec = new Vector.<MovieClip>();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = m_achRender["fla_txtPlayerName" + (_loc3_ + 1)];
            _loc1_.text = "";
            m_playerList.push(_loc1_);
            _loc5_ = m_achRender["fla_txtPlayerDmg" + (_loc3_ + 1)];
            _loc5_.text = "";
            m_playerDMGList.push(_loc5_);
            _loc6_ = new ResetBitmap();
            m_avatarVec.push(_loc6_);
            _loc2_ = m_achRender["fla_mcAvatarHolder" + (_loc3_ + 1)] as MovieClip;
            m_heroHolderList.push(_loc2_);
            m_mcBgVec.push(m_achRender["fla_mcBg" + (_loc3_ + 1)] as MovieClip);
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_heroHolderList[_loc4_].addChild(m_avatarVec[_loc4_]);
            _loc4_++;
         }
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      public function updateAchInfo(param1:logData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SoulAvatarData = null;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_playerList[_loc3_].visible = false;
            m_playerDMGList[_loc3_].visible = false;
            m_mcBgVec[_loc3_].visible = false;
            m_avatarVec[_loc3_].getBitmapDataByStr("");
            _loc3_++;
         }
         m_txtRank.text = param1.Id;
         m_txtTotalDmg.text = ChaosDemoControl.getInstance().formatWanStr(String(param1.totalDmg));
         m_data = param1.playerInfoList;
         if(m_data.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < m_data.length)
            {
               m_playerList[_loc4_].visible = true;
               m_playerList[_loc4_].text = m_data[_loc4_][2];
               m_playerDMGList[_loc4_].visible = true;
               m_playerDMGList[_loc4_].text = ChaosDemoControl.getInstance().formatWanStr(String(m_data[_loc4_][1]));
               m_mcBgVec[_loc4_].visible = true;
               _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_data[_loc4_][0]);
               if(_loc2_ != null)
               {
                  m_avatarVec[_loc4_].getBitmapDataByStr(_loc2_.smallCircleBattleAvatar);
               }
               _loc4_++;
            }
         }
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as logData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 5;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

