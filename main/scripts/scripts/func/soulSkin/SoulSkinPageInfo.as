package func.soulSkin
{
   import cfg.Global;
   import data.soul.SoulSkinData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   
   public class SoulSkinPageInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_viewPreview:SoulSkinInfoPreview;
      
      private var m_viewList:SoulSkinInfoList;
      
      private var m_viewSoul:SoulSkinSlotView;
      
      private var m_viewMall:SoulSkinMall;
      
      private var m_mcNormal:MovieClip;
      
      private var m_mcMall:MovieClip;
      
      public function SoulSkinPageInfo(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_viewSoul = new SoulSkinSlotView(m_content["fla_mcSoulView"] as MovieClip,1);
         m_viewPreview = new SoulSkinInfoPreview(m_content["fla_mcPreSkin"] as MovieClip);
         m_viewList = new SoulSkinInfoList(m_content["fla_mcSkinList"] as MovieClip,m_viewPreview);
         m_viewMall = new SoulSkinMall(m_content["fla_mcMall"] as MovieClip);
         m_mcNormal = m_content["fla_mcNormalBg"];
         m_mcMall = m_content["fla_mcMallBg"];
      }
      
      public function addAllEventListener() : void
      {
         m_viewList.addAllEventListener();
         Global.g_LocalEvents.addEventListener("SOULSKIN_CHANGED",onChange);
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onChange);
      }
      
      public function removeAllEventListener() : void
      {
         m_viewList.removeAllEventListener();
         Global.g_LocalEvents.removeEventListener("SOULSKIN_CHANGED",onChange);
         Global.g_LocalEvents.removeEventListener("SOUL_LIST_CHANGED",onChange);
      }
      
      private function onChange(param1:LocalEvent) : void
      {
         m_viewList.refresh();
         m_viewPreview.refresh();
         m_viewMall.refresh();
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc2_:Boolean = SoulSkinControl.getInstance().checkGroupSoulSkin();
         m_viewSoul.setVisible(!_loc2_);
         m_viewMall.setVisible(_loc2_);
         if(_loc2_)
         {
            m_mcNormal.visible = false;
            m_mcMall.visible = true;
         }
         else
         {
            m_mcNormal.visible = true;
            m_mcMall.visible = false;
         }
         switch(param1 - 1)
         {
            case 0:
               m_viewList.refresh();
               break;
            case 14:
               m_viewSoul.refresh();
               break;
            case 15:
               break;
            default:
               m_viewList.refresh();
               m_viewSoul.refresh();
               m_viewPreview.refresh();
               m_viewMall.refresh();
         }
      }
      
      public function previewSoulSkin(param1:SoulSkinData) : void
      {
         m_viewPreview.previewSkin(param1);
         m_viewList.clearSelectItem();
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         m_viewPreview.previewSoulHalo(param1);
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         m_viewPreview.previewSoulWater(param1,param2);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

